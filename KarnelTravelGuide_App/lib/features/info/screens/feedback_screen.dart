import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/theme.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../shared/widgets/loading_widget.dart';
import '../../../shared/widgets/rating_stars.dart';
import '../../auth/providers/auth_provider.dart';
import '../providers/info_provider.dart';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key, this.targetType = 'GENERAL', this.targetId});

  final String targetType;
  final int? targetId;

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _titleCtrl = TextEditingController();
  final _contentCtrl = TextEditingController();
  int _rating = 5;

  @override
  void initState() {
    super.initState();
    final user = context.read<AuthProvider>().user;
    if (user != null) {
      _nameCtrl.text = user.fullName;
      _emailCtrl.text = user.email;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<InfoProvider>().loadFeedbacks(
            targetType: widget.targetType == 'GENERAL' ? null : widget.targetType,
            targetId: widget.targetId,
          );
    });
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _titleCtrl.dispose();
    _contentCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final info = context.read<InfoProvider>();
    final ok = await info.submitFeedback(
      targetType: widget.targetType,
      targetId: widget.targetId,
      fullName: _nameCtrl.text,
      email: _emailCtrl.text,
      rating: _rating,
      title: _titleCtrl.text,
      content: _contentCtrl.text,
    );
    if (!mounted) return;
    if (ok) {
      _titleCtrl.clear();
      _contentCtrl.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Thank you! Your review has been submitted for approval.')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(info.error ?? 'Could not submit feedback.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final info = context.watch<InfoProvider>();
    final tr = context.tr;

    return Scaffold(
      appBar: AppBar(title: Text(tr('feedback_menu'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(tr('share_experience'), style: AppTheme.eyebrow()),
                    const SizedBox(height: 4),
                    Text(tr('write_a_review'), style: AppTheme.editorialHeading(fontSize: 20)),
                    const SizedBox(height: 12),
                    Text(tr('your_rating'), style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5)),
                    const SizedBox(height: 8),
                    Row(
                      children: List.generate(5, (index) {
                        final star = index + 1;
                        return IconButton(
                          onPressed: () => setState(() => _rating = star),
                          icon: Icon(
                            star <= _rating ? Icons.star_rounded : Icons.star_outline_rounded,
                            color: AppColors.accent,
                            size: 30,
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 8),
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
                    AppTextField(controller: _titleCtrl, label: tr('review_title_opt')),
                    const SizedBox(height: 12),
                    AppTextField(
                      controller: _contentCtrl,
                      label: tr('your_feedback'),
                      maxLines: 4,
                      validator: (v) => Validators.requiredField(v, label: tr('your_feedback')),
                    ),
                    const SizedBox(height: 16),
                    AppButton(
                      label: tr('submit_review'),
                      isLoading: info.isSubmitting,
                      onPressed: _submit,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(tr('community_reviews'), style: AppTheme.eyebrow()),
          const SizedBox(height: 6),
          Text(tr('verified_feedback'), style: AppTheme.editorialHeading(fontSize: 20)),
          const SizedBox(height: 12),
          if (info.isLoadingFeedbacks)
            LoadingWidget(message: tr('loading_reviews'))
          else if (info.feedbacks.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Text(tr('no_reviews_yet'), style: const TextStyle(color: AppColors.textMuted)),
            )
          else
            ...info.feedbacks.map((fb) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(fb.fullName, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary)),
                            RatingStars(rating: fb.rating.toDouble(), size: 15),
                          ],
                        ),
                        if (fb.title.isNotEmpty) ...[
                          const SizedBox(height: 6),
                          Text(fb.title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                        ],
                        const SizedBox(height: 4),
                        Text(fb.content, style: const TextStyle(color: AppColors.text, fontSize: 13.5, height: 1.45)),
                        if (fb.createdAt != null) ...[
                          const SizedBox(height: 6),
                          Text(
                            AppHelpers.formatDate(fb.createdAt),
                            style: const TextStyle(color: AppColors.textMuted, fontSize: 11.5),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}
