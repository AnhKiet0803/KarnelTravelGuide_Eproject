import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../auth/providers/auth_provider.dart';
import '../providers/info_provider.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _subjectCtrl = TextEditingController();
  final _messageCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    final user = context.read<AuthProvider>().user;
    if (user != null) {
      _nameCtrl.text = user.fullName;
      _emailCtrl.text = user.email;
      _phoneCtrl.text = user.phone;
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _subjectCtrl.dispose();
    _messageCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final info = context.read<InfoProvider>();
    final ok = await info.submitContact(
      fullName: _nameCtrl.text,
      email: _emailCtrl.text,
      phone: _phoneCtrl.text,
      subject: _subjectCtrl.text,
      message: _messageCtrl.text,
    );
    if (!mounted) return;
    if (ok) {
      _subjectCtrl.clear();
      _messageCtrl.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Your message has been sent! Our concierge will reply shortly.')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(info.error ?? 'Could not send message.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final info = context.watch<InfoProvider>();
    final tr = context.tr;

    return Scaffold(
      appBar: AppBar(title: Text(tr('contact_menu'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _ContactChannelRow(
                    icon: Icons.phone_in_talk_outlined,
                    title: tr('hotline_247'),
                    value: AppConstants.supportPhone,
                  ),
                  const Divider(height: 20),
                  _ContactChannelRow(
                    icon: Icons.email_outlined,
                    title: tr('concierge_email'),
                    value: AppConstants.supportEmail,
                  ),
                  const Divider(height: 20),
                  _ContactChannelRow(
                    icon: Icons.location_on_outlined,
                    title: tr('danang_hq'),
                    value: AppConstants.headquartersAddress,
                  ),
                  const Divider(height: 20),
                  _ContactChannelRow(
                    icon: Icons.schedule_rounded,
                    title: tr('operating_hours_label'),
                    value: AppConstants.operatingHours,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(tr('send_inquiry'), style: AppTheme.eyebrow()),
                    const SizedBox(height: 4),
                    Text(tr('how_can_we_help'), style: AppTheme.editorialHeading(fontSize: 20)),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: AppConstants.contactQuickTopics.map((topic) {
                        return ActionChip(
                          backgroundColor: AppColors.softSection,
                          labelStyle: const TextStyle(
                            fontSize: 12,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                          label: Text(topic),
                          onPressed: () => _subjectCtrl.text = topic,
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 14),
                    AppTextField(
                      controller: _nameCtrl,
                      label: tr('full_name'),
                      validator: (v) => Validators.requiredField(v, label: tr('full_name')),
                    ),
                    const SizedBox(height: 12),
                    AppTextField(
                      controller: _emailCtrl,
                      label: tr('email_address'),
                      keyboardType: TextInputType.emailAddress,
                      validator: Validators.email,
                    ),
                    const SizedBox(height: 12),
                    AppTextField(
                      controller: _phoneCtrl,
                      label: tr('phone_optional'),
                      keyboardType: TextInputType.phone,
                      validator: Validators.phone,
                    ),
                    const SizedBox(height: 12),
                    AppTextField(
                      controller: _subjectCtrl,
                      label: tr('subject'),
                      validator: (v) => Validators.requiredField(v, label: tr('subject')),
                    ),
                    const SizedBox(height: 12),
                    AppTextField(
                      controller: _messageCtrl,
                      label: tr('message'),
                      maxLines: 4,
                      validator: (v) => Validators.requiredField(v, label: tr('message')),
                    ),
                    const SizedBox(height: 18),
                    AppButton(
                      label: tr('send_message'),
                      icon: Icons.send_rounded,
                      isLoading: info.isSubmitting,
                      onPressed: _submit,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactChannelRow extends StatelessWidget {
  const _ContactChannelRow({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.secondaryLight,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppColors.secondaryDark, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5, color: AppColors.primary)),
              const SizedBox(height: 2),
              Text(value, style: const TextStyle(color: AppColors.textMuted, fontSize: 13)),
            ],
          ),
        ),
      ],
    );
  }
}