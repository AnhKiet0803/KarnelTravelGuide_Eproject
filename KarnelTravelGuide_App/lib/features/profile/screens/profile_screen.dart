import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/locale_provider.dart';
import '../../../app/route_names.dart';
import '../../../app/theme.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../auth/providers/auth_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, this.embedded = false});

  final bool embedded;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  String? _syncedUserSignature;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final auth = context.read<AuthProvider>();
      if (auth.isAuthenticated) {
        auth.refreshProfile();
      }
    });
  }

  void _syncFromUser(AuthProvider auth) {
    final user = auth.user;
    if (user == null) {
      _syncedUserSignature = null;
      return;
    }
    final signature = '${user.username}|${user.fullName}|${user.phone}|${user.address}';
    if (_syncedUserSignature != signature) {
      _syncedUserSignature = signature;
      _fullNameCtrl.text = user.fullName;
      _phoneCtrl.text = user.phone;
      _addressCtrl.text = user.address;
    }
  }

  @override
  void dispose() {
    _fullNameCtrl.dispose();
    _phoneCtrl.dispose();
    _addressCtrl.dispose();
    super.dispose();
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();
    final ok = await auth.updateProfile(
      fullName: _fullNameCtrl.text,
      phone: _phoneCtrl.text,
      address: _addressCtrl.text,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          ok
              ? context.tr('profile_updated')
              : (auth.error ?? context.tr('profile_update_failed')),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final localeProvider = context.watch<LocaleProvider>();
    final tr = context.tr;
    _syncFromUser(auth);

    final body = ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (!auth.isAuthenticated) ...[
          Card(
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                      color: AppColors.primaryLight,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.person_outline_rounded, size: 36, color: AppColors.primary),
                  ),
                  const SizedBox(height: 12),
                  Text(tr('sign_in_title'), style: AppTheme.editorialHeading(fontSize: 20)),
                  const SizedBox(height: 6),
                  Text(
                    tr('sign_in_subtitle'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: AppColors.textMuted, fontSize: 13.5),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: AppButton(
                          label: tr('sign_in'),
                          onPressed: () async {
                            final ok = await Navigator.pushNamed(context, AppRoutes.login);
                            if (ok == true && context.mounted) {
                              context.read<AuthProvider>().refreshProfile();
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: AppButton(
                          label: tr('register'),
                          variant: AppButtonVariant.outline,
                          onPressed: () => Navigator.pushNamed(context, AppRoutes.register),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ] else ...[
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 26,
                          backgroundColor: AppColors.primary,
                          child: Text(
                            (auth.user!.fullName.isNotEmpty
                                    ? auth.user!.fullName[0]
                                    : auth.user!.username[0])
                                .toUpperCase(),
                            style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                auth.user!.fullName.isNotEmpty ? auth.user!.fullName : auth.user!.username,
                                style: AppTheme.editorialHeading(fontSize: 18),
                              ),
                              Text(
                                '${auth.user!.email} • @${auth.user!.username}',
                                style: const TextStyle(color: AppColors.textMuted, fontSize: 12.5),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 28),
                    Text(tr('personal_details'), style: AppTheme.eyebrow()),
                    const SizedBox(height: 12),
                    AppTextField(
                      controller: _fullNameCtrl,
                      label: tr('full_name'),
                      prefixIcon: Icons.badge_outlined,
                      validator: (v) => Validators.requiredField(v, label: tr('full_name')),
                    ),
                    const SizedBox(height: 12),
                    AppTextField(
                      controller: _phoneCtrl,
                      label: tr('phone_number'),
                      prefixIcon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                      validator: Validators.phone,
                    ),
                    const SizedBox(height: 12),
                    AppTextField(
                      controller: _addressCtrl,
                      label: tr('address'),
                      prefixIcon: Icons.location_on_outlined,
                    ),
                    const SizedBox(height: 16),
                    AppButton(
                      label: tr('save_changes'),
                      isLoading: auth.isLoading,
                      onPressed: _saveProfile,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
        const SizedBox(height: 16),

        // Language Settings Card
        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.secondaryLight,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.language_rounded, color: AppColors.secondaryDark, size: 20),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tr('language_settings'),
                        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14.5),
                      ),
                      Text(
                        tr('language_subtitle'),
                        style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                SegmentedButton<String>(
                  showSelectedIcon: false,
                  style: ButtonStyle(
                    visualDensity: VisualDensity.compact,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    padding: WidgetStateProperty.all(const EdgeInsets.symmetric(horizontal: 10)),
                  ),
                  segments: const [
                    ButtonSegment(value: 'vi', label: Text('VI', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700))),
                    ButtonSegment(value: 'en', label: Text('EN', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700))),
                  ],
                  selected: {localeProvider.languageCode},
                  onSelectionChanged: (set) {
                    if (set.isNotEmpty) {
                      localeProvider.setLanguage(set.first);
                    }
                  },
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        Card(
          child: Column(
            children: [
              _menuTile(
                icon: Icons.confirmation_number_outlined,
                title: tr('my_bookings_menu'),
                subtitle: tr('my_bookings_subtitle'),
                onTap: () => Navigator.pushNamed(context, AppRoutes.myBookings),
              ),
              if (auth.isAuthenticated) ...[
                const Divider(height: 1),
                _menuTile(
                  icon: Icons.notifications_none_rounded,
                  title: tr('notifications_menu'),
                  subtitle: tr('notifications_subtitle'),
                  onTap: () => Navigator.pushNamed(context, AppRoutes.notifications),
                ),
                const Divider(height: 1),
                _menuTile(
                  icon: Icons.lock_outline_rounded,
                  title: tr('change_password_menu'),
                  subtitle: tr('change_password_subtitle'),
                  onTap: () => Navigator.pushNamed(context, AppRoutes.changePassword),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Column(
            children: [
              _menuTile(
                icon: Icons.local_offer_outlined,
                title: tr('promotions_menu'),
                subtitle: tr('promotions_subtitle'),
                onTap: () => Navigator.pushNamed(context, AppRoutes.promotions),
              ),
              const Divider(height: 1),
              _menuTile(
                icon: Icons.info_outline_rounded,
                title: tr('about_menu'),
                subtitle: tr('about_subtitle'),
                onTap: () => Navigator.pushNamed(context, AppRoutes.about),
              ),
              const Divider(height: 1),
              _menuTile(
                icon: Icons.support_agent_rounded,
                title: tr('contact_menu'),
                subtitle: tr('contact_subtitle'),
                onTap: () => Navigator.pushNamed(context, AppRoutes.contact),
              ),
              const Divider(height: 1),
              _menuTile(
                icon: Icons.star_outline_rounded,
                title: tr('feedback_menu'),
                subtitle: tr('feedback_subtitle'),
                onTap: () => Navigator.pushNamed(context, AppRoutes.feedback),
              ),
            ],
          ),
        ),
        if (auth.isAuthenticated) ...[
          const SizedBox(height: 16),
          AppButton(
            label: tr('sign_out'),
            icon: Icons.logout_rounded,
            variant: AppButtonVariant.danger,
            onPressed: () async {
              await auth.logout();
              _syncedUserSignature = null;
            },
          ),
        ],
        const SizedBox(height: 80),
      ],
    );

    if (widget.embedded) return body;
    return Scaffold(appBar: AppBar(title: Text(tr('title_profile'))), body: body);
  }

  Widget _menuTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.primaryLight,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: AppColors.primary, size: 20),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14.5)),
      subtitle: Text(subtitle, style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
      trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
      onTap: onTap,
    );
  }
}
