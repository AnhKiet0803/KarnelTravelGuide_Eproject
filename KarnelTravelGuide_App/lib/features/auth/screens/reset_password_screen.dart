import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/route_names.dart';
import '../../../app/theme.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../providers/auth_provider.dart';
import '../widgets/auth_header.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key, this.initialToken});

  final String? initialToken;

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _tokenCtrl;
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tokenCtrl = TextEditingController(text: widget.initialToken ?? '');
  }

  @override
  void dispose() {
    _tokenCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final ok = await context.read<AuthProvider>().resetPassword(
          _tokenCtrl.text,
          _passwordCtrl.text,
        );
    if (!mounted) return;
    if (ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Password reset successfully. Please sign in.')),
      );
      Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (r) => r.isFirst);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final tr = context.tr;

    return Scaffold(
      appBar: AppBar(title: Text(tr('reset_password_title'))),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AuthHeader(
                          title: tr('create_new_password'),
                          subtitle: tr('reset_subtitle'),
                        ),
                        const SizedBox(height: 22),
                        if (auth.error != null) ...[
                          Text(auth.error!, style: const TextStyle(color: AppColors.error, fontSize: 13)),
                          const SizedBox(height: 12),
                        ],
                        AppTextField(
                          controller: _tokenCtrl,
                          label: tr('reset_token'),
                          prefixIcon: Icons.vpn_key_outlined,
                          validator: (v) => Validators.requiredField(v, label: tr('reset_token')),
                        ),
                        const SizedBox(height: 12),
                        AppTextField(
                          controller: _passwordCtrl,
                          label: tr('new_password'),
                          prefixIcon: Icons.lock_outline_rounded,
                          obscureText: true,
                          validator: Validators.password,
                        ),
                        const SizedBox(height: 12),
                        AppTextField(
                          controller: _confirmCtrl,
                          label: tr('confirm_new_password'),
                          prefixIcon: Icons.lock_reset_rounded,
                          obscureText: true,
                          validator: (v) => Validators.confirmPassword(v, _passwordCtrl.text),
                        ),
                        const SizedBox(height: 20),
                        AppButton(
                          label: tr('reset_password_title'),
                          isLoading: auth.isLoading,
                          onPressed: _submit,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
