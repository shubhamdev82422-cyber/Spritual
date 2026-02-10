import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../core/animations/app_animations.dart';
import '../../../../core/navigation/app_navigator.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_snackbar.dart';
import '../../../../core/utils/auth_error_message.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/validators/form_validators.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../bloc/auth/auth_bloc.dart';
import '../../../bloc/auth/auth_event.dart';
import '../../../bloc/auth/auth_state.dart';
import '../../../widgets/auth/auth_footer_link.dart';
import '../../../widgets/common/custom_button.dart';
import '../../../widgets/common/custom_text_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _birthTimeController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  DateTime? _selectedBirthDate;
  TimeOfDay? _selectedBirthTime;
  String? _selectedGender;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _birthTimeController.dispose();
    super.dispose();
  }

  Future<void> _selectBirthDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedBirthDate ??
          DateTime.now().subtract(const Duration(days: 365 * 18)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: AppColors.textOnPrimary,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedBirthDate) {
      setState(() {
        _selectedBirthDate = picked;
      });
    }
  }

  Future<void> _selectBirthTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedBirthTime ?? const TimeOfDay(hour: 12, minute: 0),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: AppColors.textOnPrimary,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedBirthTime) {
      setState(() {
        _selectedBirthTime = picked;
        _birthTimeController.text = FormValidators.formatTimeToString(picked);
      });
    }
  }

  void _handleRegister() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
            AuthRegisterRequested(
              email: _emailController.text.trim(),
              password: _passwordController.text,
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
              gender: _selectedGender,
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.register,
          style: AppTextStyles.titleLarge,
        ),
      ),
      body: SafeArea(
        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthAuthenticated) {
              AppNavigator.toHome(context);
            } else if (state is AuthError) {
              AppSnackBar.showError(
                context,
                AuthErrorMessage.fromCode(state.code, state.message),
              );
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              padding: Responsive.padding(context, all: 24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: Responsive.height(context, 2)),
                    // Name Field
                    AppAnimations.fadeIn(
                      child: CustomTextField(
                        controller: _nameController,
                        label: l10n.name,
                        hint: 'Enter your name',
                        prefixIcon: Icon(
                          Icons.person_outlined,
                          size: Responsive.iconSize(context, 20),
                        ),
                        validator: (value) => FormValidators.name(value),
                      ),
                    ),
                    SizedBox(height: Responsive.height(context, 2)),
                    // Email Field
                    AppAnimations.fadeIn(
                      delay: const Duration(milliseconds: 100),
                      child: CustomTextField(
                        controller: _emailController,
                        label: l10n.email,
                        hint: 'example@email.com',
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: Icon(
                          Icons.email_outlined,
                          size: Responsive.iconSize(context, 20),
                        ),
                        validator: FormValidators.email,
                      ),
                    ),
                    SizedBox(height: Responsive.height(context, 2)),
                    // Phone Field (Optional)
                    AppAnimations.fadeIn(
                      delay: const Duration(milliseconds: 200),
                      child: CustomTextField(
                        controller: _phoneController,
                        label: 'Phone (Optional)',
                        hint: '1234567890',
                        keyboardType: TextInputType.phone,
                        prefixIcon: Icon(
                          Icons.phone_outlined,
                          size: Responsive.iconSize(context, 20),
                        ),
                        validator: (value) => FormValidators.phone(value),
                      ),
                    ),
                    SizedBox(height: Responsive.height(context, 2)),
                    // Birth Date Field
                    AppAnimations.fadeIn(
                      delay: const Duration(milliseconds: 250),
                      child: InkWell(
                        onTap: _selectBirthDate,
                        child: InputDecorator(
                          decoration: InputDecoration(
                            labelText: 'Birth Date (Optional)',
                            hintText: 'Select your birth date',
                            prefixIcon: Icon(
                              Icons.calendar_today_outlined,
                              size: Responsive.iconSize(context, 20),
                            ),
                            filled: true,
                            fillColor: AppColors.surfaceVariant,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                  Responsive.radius(context, 12)),
                              borderSide:
                                  const BorderSide(color: AppColors.border),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                  Responsive.radius(context, 12)),
                              borderSide:
                                  const BorderSide(color: AppColors.border),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                  Responsive.radius(context, 12)),
                              borderSide: const BorderSide(
                                  color: AppColors.primary, width: 2),
                            ),
                            contentPadding: Responsive.padding(
                              context,
                              horizontal: 16,
                              vertical: 16,
                            ),
                          ),
                          child: Text(
                            _selectedBirthDate != null
                                ? DateFormat('yyyy-MM-dd')
                                    .format(_selectedBirthDate!)
                                : 'Select birth date',
                            style: _selectedBirthDate != null
                                ? AppTextStyles.bodyLarge
                                : AppTextStyles.bodyMedium.copyWith(
                                    color: AppColors.textTertiary,
                                  ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: Responsive.height(context, 2)),
                    // Birth Time Field
                    AppAnimations.fadeIn(
                      delay: const Duration(milliseconds: 300),
                      child: InkWell(
                        onTap: _selectBirthTime,
                        child: InputDecorator(
                          decoration: InputDecoration(
                            labelText: 'Birth Time (Optional)',
                            hintText: 'Select your birth time',
                            prefixIcon: Icon(
                              Icons.access_time_outlined,
                              size: Responsive.iconSize(context, 20),
                            ),
                            filled: true,
                            fillColor: AppColors.surfaceVariant,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                  Responsive.radius(context, 12)),
                              borderSide:
                                  const BorderSide(color: AppColors.border),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                  Responsive.radius(context, 12)),
                              borderSide:
                                  const BorderSide(color: AppColors.border),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                  Responsive.radius(context, 12)),
                              borderSide: const BorderSide(
                                  color: AppColors.primary, width: 2),
                            ),
                            contentPadding: Responsive.padding(
                              context,
                              horizontal: 16,
                              vertical: 16,
                            ),
                          ),
                          child: Text(
                            _selectedBirthTime != null
                                ? FormValidators.formatTimeToString(
                                    _selectedBirthTime!)
                                : 'Select birth time',
                            style: _selectedBirthTime != null
                                ? AppTextStyles.bodyLarge
                                : AppTextStyles.bodyMedium.copyWith(
                                    color: AppColors.textTertiary,
                                  ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: Responsive.height(context, 2)),
                    // Gender Field
                    AppAnimations.fadeIn(
                      delay: const Duration(milliseconds: 350),
                      child: DropdownButtonFormField<String>(
                        value: _selectedGender,
                        decoration: InputDecoration(
                          labelText: 'Gender (Optional)',
                          hintText: 'Select your gender',
                          prefixIcon: Icon(
                            Icons.person_outline,
                            size: Responsive.iconSize(context, 20),
                          ),
                          filled: true,
                          fillColor: AppColors.surfaceVariant,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                                Responsive.radius(context, 12)),
                            borderSide:
                                const BorderSide(color: AppColors.border),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                                Responsive.radius(context, 12)),
                            borderSide:
                                const BorderSide(color: AppColors.border),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                                Responsive.radius(context, 12)),
                            borderSide: const BorderSide(
                                color: AppColors.primary, width: 2),
                          ),
                          contentPadding: Responsive.padding(
                            context,
                            horizontal: 16,
                            vertical: 16,
                          ),
                        ),
                        items: const [
                          DropdownMenuItem(value: 'male', child: Text('Male')),
                          DropdownMenuItem(
                              value: 'female', child: Text('Female')),
                          DropdownMenuItem(
                              value: 'other', child: Text('Other')),
                        ],
                        onChanged: (value) {
                          setState(() {
                            _selectedGender = value;
                          });
                        },
                        validator: (value) => FormValidators.gender(value),
                        style: AppTextStyles.bodyLarge,
                      ),
                    ),
                    SizedBox(height: Responsive.height(context, 2)),
                    // Password Field
                    AppAnimations.fadeIn(
                      delay: const Duration(milliseconds: 400),
                      child: CustomTextField(
                        controller: _passwordController,
                        label: l10n.password,
                        hint: 'Enter your password',
                        obscureText: _obscurePassword,
                        prefixIcon: Icon(
                          Icons.lock_outlined,
                          size: Responsive.iconSize(context, 20),
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            size: Responsive.iconSize(context, 20),
                          ),
                          onPressed: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                        ),
                        validator: FormValidators.password,
                      ),
                    ),
                    SizedBox(height: Responsive.height(context, 2)),
                    // Confirm Password Field
                    AppAnimations.fadeIn(
                      delay: const Duration(milliseconds: 450),
                      child: CustomTextField(
                        controller: _confirmPasswordController,
                        label: 'Confirm Password',
                        hint: 'Re-enter your password',
                        obscureText: _obscureConfirmPassword,
                        prefixIcon: Icon(
                          Icons.lock_outlined,
                          size: Responsive.iconSize(context, 20),
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscureConfirmPassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            size: Responsive.iconSize(context, 20),
                          ),
                          onPressed: () {
                            setState(() {
                              _obscureConfirmPassword =
                                  !_obscureConfirmPassword;
                            });
                          },
                        ),
                        validator: (value) => FormValidators.confirmPassword(
                          value,
                          _passwordController.text,
                        ),
                      ),
                    ),
                    SizedBox(height: Responsive.height(context, 4)),
                    // Register Button
                    AppAnimations.fadeIn(
                      delay: const Duration(milliseconds: 500),
                      child: CustomButton(
                        text: l10n.register,
                        onPressed:
                            state is AuthLoading ? null : _handleRegister,
                        isLoading: state is AuthLoading,
                      ),
                    ),
                    SizedBox(height: Responsive.height(context, 2)),
                    // Login Link
                    AppAnimations.fadeIn(
                      delay: const Duration(milliseconds: 600),
                      child: AuthFooterLink(
                        promptText: 'Already have an account? ',
                        actionText: l10n.login,
                        onAction: () => AppNavigator.pop(context),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
