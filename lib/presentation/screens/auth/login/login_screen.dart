import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/animations/app_animations.dart';
import '../../../../core/navigation/app_navigator.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_snackbar.dart';
import '../../../../core/utils/auth_error_message.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../bloc/auth/auth_bloc.dart';
import '../../../bloc/auth/auth_event.dart';
import '../../../bloc/auth/auth_state.dart';
import '../../../widgets/common/custom_button.dart';
import '../../../widgets/common/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
            AuthLoginRequested(
              email: _emailController.text.trim(),
              password: _passwordController.text,
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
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
                    SizedBox(height: Responsive.height(context, 5)),
                    // Logo/Icon
                    AppAnimations.fadeIn(
                      child: Center(
                        child: Container(
                          width: Responsive.width(context, 25),
                          height: Responsive.width(context, 25),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primary.withOpacity(0.3),
                                blurRadius: 20,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.self_improvement,
                            size: Responsive.iconSize(context, 50),
                            color: AppColors.textOnPrimary,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: Responsive.height(context, 4)),
                    // Title
                    AppAnimations.slideInFromTop(
                      child: Text(
                        l10n.welcome,
                        style: AppTextStyles.headlineLarge.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(height: Responsive.height(context, 6)),
                    // Email Field
                    AppAnimations.fadeIn(
                      delay: const Duration(milliseconds: 200),
                      child: CustomTextField(
                        controller: _emailController,
                        label: l10n.email,
                        hint: 'example@email.com',
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: Icon(
                          Icons.email_outlined,
                          size: Responsive.iconSize(context, 20),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your email';
                          }
                          if (!value.contains('@') || !value.contains('.')) {
                            return 'Please enter a valid email';
                          }
                          return null;
                        },
                      ),
                    ),
                    SizedBox(height: Responsive.height(context, 2)),
                    // Password Field
                    AppAnimations.fadeIn(
                      delay: const Duration(milliseconds: 300),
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
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          }
                          if (value.length < 6) {
                            return 'Password must be at least 6 characters';
                          }
                          return null;
                        },
                      ),
                    ),
                    SizedBox(height: Responsive.height(context, 1)),
                    // Forgot Password
                    AppAnimations.fadeIn(
                      delay: const Duration(milliseconds: 400),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () =>
                              AppNavigator.toForgotPassword(context),
                          child: Text(
                            l10n.forgotPassword,
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: Responsive.height(context, 3)),
                    // Login Button
                    AppAnimations.fadeIn(
                      delay: const Duration(milliseconds: 500),
                      child: CustomButton(
                        text: l10n.login,
                        onPressed: state is AuthLoading ? null : _handleLogin,
                        isLoading: state is AuthLoading,
                      ),
                    ),
                    SizedBox(height: Responsive.height(context, 3)),
                    // Register Link
                    AppAnimations.fadeIn(
                      delay: const Duration(milliseconds: 600),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Don't have an account? ",
                            style: AppTextStyles.bodyMedium,
                          ),
                          TextButton(
                            onPressed: () => AppNavigator.toRegister(context),
                            child: Text(
                              l10n.register,
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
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
