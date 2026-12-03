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

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameCtrl = TextEditingController();
  final _fullNameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _fullNameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _addressCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();
    final ok = await auth.register(
      username: _usernameCtrl.text,
      password: _passwordCtrl.text,
      fullName: _fullNameCtrl.text,
      email: _emailCtrl.text,
      phone: _phoneCtrl.text,
      address: _addressCtrl.text,
    );
    if (!mounted) return;
    if (ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Account created! Please sign in.')),
      );
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final tr = context.tr;

    return Scaffold(
      appBar: AppBar(title: Text(tr('create_account_title'))),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AuthHeader(
                          title: tr('join_karnel'),
                          subtitle: tr('register_subtitle'),
                        ),
                        const SizedBox(height: 22),
                        if (auth.error != null) ...[
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.errorBg,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(auth.error!, style: const TextStyle(color: AppColors.error, fontSize: 13)),
                          ),
                          const SizedBox(height: 16),
                        ],
                        AppTextField(
                          controller: _usernameCtrl,
                          label: tr('username'),
                          prefixIcon: Icons.alternate_email_rounded,
                          validator: Validators.username,
                        ),
                        const SizedBox(height: 12),
                        AppTextField(
                          controller: _fullNameCtrl,
                          label: tr('full_name'),
                          prefixIcon: Icons.badge_outlined,
                          validator: (v) => Validators.requiredField(v, label: tr('full_name')),
                        ),
                        const SizedBox(height: 12),
                        AppTextField(
                          controller: _emailCtrl,
                          label: tr('email_address'),
                          prefixIcon: Icons.email_outlined,
                          keyboardType: TextInputType.emailAddress,
                          validator: Validators.email,
                        ),
                        const SizedBox(height: 12),
                        AppTextField(
                          controller: _phoneCtrl,
                          label: tr('phone_optional'),
                          prefixIcon: Icons.phone_outlined,
                          keyboardType: TextInputType.phone,
                          validator: Validators.phone,
                        ),
                        const SizedBox(height: 12),
                        AppTextField(
                          controller: _addressCtrl,
                          label: tr('address_optional'),
                          prefixIcon: Icons.location_on_outlined,
                        ),
                        const SizedBox(height: 12),
                        AppTextField(
                          controller: _passwordCtrl,
                          label: tr('password'),
                          prefixIcon: Icons.lock_outline_rounded,
                          obscureText: true,
                          validator: Validators.password,
                        ),
                        const SizedBox(height: 12),
                        AppTextField(
                          controller: _confirmCtrl,
                          label: tr('confirm_password'),
                          prefixIcon: Icons.lock_reset_rounded,
                          obscureText: true,
                          validator: (v) => Validators.confirmPassword(v, _passwordCtrl.text),
                        ),
                        const SizedBox(height: 20),
                        AppButton(
                          label: tr('create_account_title'),
                          isLoading: auth.isLoading,
                          onPressed: _submit,
                        ),
                        const SizedBox(height: 14),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(tr('already_have_account'), style: const TextStyle(color: AppColors.textMuted)),
                            TextButton(
                              onPressed: () {
                                auth.clearError();
                                Navigator.pushReplacementNamed(context, AppRoutes.login);
                              },
                              child: Text(tr('sign_in')),
                            ),
                          ],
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
