import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/navigation/app_navigator.dart';
import '../../../core/services/media_picker_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/validators/form_validators.dart';
import '../../../injection/dependency_injection.dart';
import '../../../l10n/app_localizations.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/auth/auth_event.dart';
import '../../bloc/auth/auth_state.dart';
import '../../widgets/common/custom_button.dart';
import '../../widgets/common/custom_text_field.dart';
import '../../../data/repositories/media_repository.dart';

/// Profile screen: fetch profile from API, show all registration fields (name, phone, birth date, birth time, gender).
/// Email and gender are read-only and never updated.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _birthDateController;
  late TextEditingController _birthTimeController;
  DateTime? _selectedBirthDate;
  TimeOfDay? _selectedBirthTime;
  String? _selectedGender;
  bool _justSaved = false;
  bool _justUpdatedAvatar = false;
  bool _initialSyncDone = false;
  bool _isUploadingAvatar = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _phoneController = TextEditingController();
    _birthDateController = TextEditingController();
    _birthTimeController = TextEditingController();
    context.read<AuthBloc>().add(AuthProfileRefreshRequested());
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _birthDateController.dispose();
    _birthTimeController.dispose();
    super.dispose();
  }

  void _syncControllersFromUser(dynamic user) {
    _nameController.text = user.name ?? '';
    _phoneController.text = user.phone ?? '';
    _selectedBirthDate = FormValidators.parseDateFromString(user.birthDate);
    _selectedBirthTime = FormValidators.parseTimeFromString(user.birthTime);
    _selectedGender = user.gender;
    _birthDateController.text = _selectedBirthDate != null
        ? FormValidators.formatDateToString(_selectedBirthDate!)
        : '';
    _birthTimeController.text = _selectedBirthTime != null
        ? FormValidators.formatTimeToString(_selectedBirthTime!)
        : '';
  }

  Future<void> _pickBirthDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedBirthDate ?? DateTime(2000, 1, 1),
      firstDate: DateTime(1900, 1, 1),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedBirthDate) {
      setState(() {
        _selectedBirthDate = picked;
        _birthDateController.text = FormValidators.formatDateToString(picked);
      });
    }
  }

  Future<void> _pickBirthTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedBirthTime ?? const TimeOfDay(hour: 8, minute: 0),
    );
    if (picked != null && picked != _selectedBirthTime) {
      setState(() {
        _selectedBirthTime = picked;
        _birthTimeController.text = FormValidators.formatTimeToString(picked);
      });
    }
  }

  void _showChangePhotoOptions() {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(Responsive.radius(context, 16)),
        ),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: Responsive.padding(context, horizontal: 24, vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.changePhoto,
                style: AppTextStyles.titleMedium,
              ),
              SizedBox(height: Responsive.height(context, 2)),
              ListTile(
                leading: const Icon(Icons.camera_alt_rounded),
                title: Text(l10n.takePhoto),
                onTap: () {
                  Navigator.pop(ctx);
                  _pickAndUploadAvatar(ImagePickSource.camera);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library_rounded),
                title: Text(l10n.chooseFromGallery),
                onTap: () {
                  Navigator.pop(ctx);
                  _pickAndUploadAvatar(ImagePickSource.gallery);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickAndUploadAvatar(ImagePickSource source) async {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    final picker = getIt<MediaPickerService>();
    final mediaRepo = getIt<MediaRepository>();

    setState(() => _isUploadingAvatar = true);

    try {
      final file = await picker.pickImageFromSource(source);
      if (file == null || !mounted) {
        setState(() => _isUploadingAvatar = false);
        return;
      }
      final url = await mediaRepo.uploadImage(file, folder: 'profile');
      if (!mounted) return;
      _justUpdatedAvatar = true;
      context.read<AuthBloc>().add(
            AuthUpdateProfileRequested(avatarUrl: url),
          );
    } catch (_) {
      if (mounted) {
        AppSnackBar.showError(context, l10n.uploadFailed);
      }
    } finally {
      if (mounted) setState(() => _isUploadingAvatar = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: BlocConsumer<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is AuthAuthenticated) {
                _syncControllersFromUser(state.user);
                if (_justUpdatedAvatar) {
                  _justUpdatedAvatar = false;
                  AppSnackBar.showSuccess(context, l10n.photoUpdated);
                } else if (_justSaved) {
                  _justSaved = false;
                  AppSnackBar.showSuccess(context, l10n.profileUpdated);
                }
              }
              if (state is AuthError) {
                _justSaved = false;
                _justUpdatedAvatar = false;
                AppSnackBar.showError(context, state.message);
              }
            },
            buildWhen: (prev, curr) {
              if (curr is AuthAuthenticated && prev is AuthLoading) return true;
              if (curr is AuthAuthenticated) return true;
              if (curr is AuthLoading) return true;
              if (curr is AuthError) return true;
              return false;
            },
            builder: (context, state) {
              if (state is AuthLoading && state is! AuthAuthenticated) {
                return const Center(
                  child: CircularProgressIndicator(
                    valueColor:
                        AlwaysStoppedAnimation<Color>(AppColors.primary),
                  ),
                );
              }

              final user = state is AuthAuthenticated ? state.user : null;
              if (user == null) {
                return Center(
                  child: Text(
                    l10n.account,
                    style: AppTextStyles.bodyLarge.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                );
              }

              if (!_initialSyncDone) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (mounted && !_initialSyncDone) {
                    _syncControllersFromUser(user);
                    setState(() => _initialSyncDone = true);
                  }
                });
              }

              return SingleChildScrollView(
                padding: Responsive.padding(context, all: 24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: Responsive.height(context, 2)),
                      Row(
                        children: [
                          IconButton(
                            onPressed: () => AppNavigator.pop(context),
                            icon: const Icon(Icons.arrow_back_rounded),
                            color: AppColors.textPrimary,
                          ),
                          Expanded(
                            child: Text(
                              l10n.editProfile,
                              style: AppTextStyles.headlineSmall.copyWith(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          const SizedBox(width: 48),
                        ],
                      ),
                      SizedBox(height: Responsive.height(context, 4)),
                      Center(
                        child: InkWell(
                          onTap: _isUploadingAvatar ? null : _showChangePhotoOptions,
                          borderRadius: BorderRadius.circular(48),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              CircleAvatar(
                                radius: 48,
                                backgroundColor: AppColors.primary.withOpacity(0.2),
                                child: user.avatarUrl != null &&
                                        user.avatarUrl!.isNotEmpty
                                    ? ClipOval(
                                        child: Image.network(
                                          user.avatarUrl!,
                                          key: ValueKey(user.avatarUrl),
                                          width: 96,
                                          height: 96,
                                          fit: BoxFit.cover,
                                          errorBuilder: (_, __, ___) => const Icon(
                                            Icons.person_rounded,
                                            size: 48,
                                            color: AppColors.primary,
                                          ),
                                        ),
                                      )
                                    : const Icon(
                                        Icons.person_rounded,
                                        size: 48,
                                        color: AppColors.primary,
                                      ),
                              ),
                              if (_isUploadingAvatar)
                                Positioned.fill(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.black38,
                                      borderRadius: BorderRadius.circular(48),
                                    ),
                                    child: const Center(
                                      child: SizedBox(
                                        width: 32,
                                        height: 32,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                              else
                                Positioned(
                                  right: 0,
                                  bottom: 0,
                                  child: Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: AppColors.surface,
                                        width: 2,
                                      ),
                                    ),
                                    child: const Icon(
                                      Icons.camera_alt_rounded,
                                      size: 18,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: Responsive.height(context, 4)),
                      CustomTextField(
                        controller: _nameController,
                        label: l10n.name,
                        hint: l10n.name,
                        prefixIcon: const Icon(Icons.person_outline_rounded),
                        keyboardType: TextInputType.name,
                      ),
                      SizedBox(height: Responsive.height(context, 2)),
                      _buildReadOnlyField(
                        context,
                        label: l10n.email,
                        value: user.email,
                        icon: Icons.email_outlined,
                      ),
                      SizedBox(height: Responsive.height(context, 2)),
                      CustomTextField(
                        controller: _phoneController,
                        label: l10n.phone,
                        hint: '10 digits',
                        prefixIcon: const Icon(Icons.phone_outlined),
                        keyboardType: TextInputType.phone,
                        validator: (v) => FormValidators.phone(v),
                      ),
                      SizedBox(height: Responsive.height(context, 2)),
                      InkWell(
                        onTap: _pickBirthDate,
                        borderRadius: BorderRadius.circular(
                            Responsive.radius(context, 12)),
                        child: IgnorePointer(
                          child: CustomTextField(
                            controller: _birthDateController,
                            label: l10n.birthDate,
                            hint: l10n.selectBirthDate,
                            prefixIcon: const Icon(Icons.calendar_today_outlined),
                            validator: (v) => FormValidators.birthDate(
                              FormValidators.parseDateFromString(v),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: Responsive.height(context, 2)),
                      InkWell(
                        onTap: _pickBirthTime,
                        borderRadius: BorderRadius.circular(
                            Responsive.radius(context, 12)),
                        child: IgnorePointer(
                          child: CustomTextField(
                            controller: _birthTimeController,
                            label: l10n.birthTime,
                            hint: l10n.selectBirthTime,
                            prefixIcon: const Icon(Icons.access_time_rounded),
                            validator: (v) => FormValidators.birthTime(v),
                          ),
                        ),
                      ),
                      SizedBox(height: Responsive.height(context, 2)),
                      _buildReadOnlyField(
                        context,
                        label: l10n.gender,
                        value: _selectedGender == 'male'
                            ? l10n.male
                            : _selectedGender == 'female'
                                ? l10n.female
                                : _selectedGender == 'other'
                                    ? l10n.other
                                    : '—',
                        icon: Icons.person_outline_rounded,
                      ),
                      SizedBox(height: Responsive.height(context, 5)),
                      BlocBuilder<AuthBloc, AuthState>(
                        buildWhen: (prev, curr) =>
                            curr is AuthLoading || curr is AuthAuthenticated,
                        builder: (context, state) {
                          final isLoading = state is AuthLoading;
                          return CustomButton(
                            text: l10n.save,
                            onPressed: isLoading ? null : _saveProfile,
                            icon: Icons.save_rounded,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildReadOnlyField(
    BuildContext context, {
    required String label,
    required String value,
    required IconData icon,
  }) {
    return Container(
      padding: Responsive.padding(context, horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant.withOpacity(0.6),
        borderRadius: BorderRadius.circular(Responsive.radius(context, 12)),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.textTertiary, size: 22),
          SizedBox(width: Responsive.width(context, 3)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                SizedBox(height: Responsive.height(context, 0.3)),
                Text(
                  value,
                  style: AppTextStyles.bodyLarge.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _saveProfile() {
    if (!_formKey.currentState!.validate()) return;
    _justSaved = true;
    context.read<AuthBloc>().add(
          AuthUpdateProfileRequested(
            name: _nameController.text.trim().isEmpty
                ? null
                : _nameController.text.trim(),
            phone: _phoneController.text.trim().isEmpty
                ? null
                : _phoneController.text.trim(),
            birthDate: _selectedBirthDate != null
                ? FormValidators.formatDateToString(_selectedBirthDate!)
                : null,
            birthTime: _selectedBirthTime != null
                ? FormValidators.formatTimeToString(_selectedBirthTime!)
                : null,
          ),
        );
  }
}
