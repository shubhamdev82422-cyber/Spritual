import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    // TODO: Implement forgot password form
    return Scaffold(
      appBar: AppBar(title: Text(l10n.forgotPassword)),
      body: const Center(
        child: Text('Forgot Password Screen - To be implemented'),
      ),
    );
  }
}
