import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/route_names.dart';
import '../../../app/theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../models/ai_models.dart';
import '../../../shared/widgets/network_image_view.dart';
import '../providers/assistant_provider.dart';

class AssistantSheet extends StatefulWidget {
  const AssistantSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const AssistantSheet(),
    );
  }

  @override
  State<AssistantSheet> createState() => _AssistantSheetState();
}

class _AssistantSheetState extends State<AssistantSheet> {
  final _inputCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AssistantProvider>().loadStarterRecommendations();
    });
  }

  @override
  void dispose() {
    _inputCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _send([String? preset]) {
    final text = preset ?? _inputCtrl.text;
    if (text.trim().isEmpty) return;
    _inputCtrl.clear();
    context.read<AssistantProvider>().sendMessage(text).then((_) {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(
          _scrollCtrl.position.maxScrollExtent + 120,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _openRec(AiRecommendationItem rec) {
    Navigator.pop(context);
    final type = rec.itemType.toUpperCase();
    if (type == 'TOUR') {
      Navigator.pushNamed(context, AppRoutes.tourDetail, arguments: rec.itemId);
    } else if (type == 'SERVICE' || type == 'PROVIDER') {
      Navigator.pushNamed(context, AppRoutes.serviceDetail, arguments: rec.itemId);
    } else {
      Navigator.pushNamed(context, AppRoutes.destinationDetail, arguments: rec.itemId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AssistantProvider>();
    final tr = context.tr;
    final height = MediaQuery.of(context).size.height * 0.86;

    return Container(
      height: height,
      decoration: const BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(18, 14, 10, 14),
            decoration: const BoxDecoration(
              gradient: AppColors.aiGradient,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFFD5F9FA),
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/images/karnel-AI.jpg',
                      fit: BoxFit.cover,
                      alignment: const Alignment(0, -0.15),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tr('ai_assistant_title'),
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'New chat',
                  icon: const Icon(Icons.refresh_rounded, color: Colors.white),
                  onPressed: provider.resetChat,
                ),
                IconButton(
                  icon: const Icon(Icons.close_rounded, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              controller: _scrollCtrl,
              padding: const EdgeInsets.all(16),
              children: [
                ...provider.messages.map((msg) => _buildBubble(msg)),
                if (provider.messages.length == 1 && provider.starterRecs.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(tr('recommended_for_you').toUpperCase(), style: AppTheme.eyebrow()),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 140,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: provider.starterRecs.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 10),
                      itemBuilder: (context, index) {
                        final rec = provider.starterRecs[index];
                        return GestureDetector(
                          onTap: () => _openRec(rec),
                          child: Container(
                            width: 190,
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: AppColors.border),
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                NetworkImageView(url: rec.resolvedImage, height: 76, width: 190),
                                Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        rec.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5, color: AppColors.primary),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        rec.locationName.isNotEmpty ? rec.locationName : rec.categoryLabel,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(color: AppColors.textMuted, fontSize: 11),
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
                ],
                if (provider.isSending)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Row(
                      children: [
                        _botAvatar(size: 28),
                        const SizedBox(width: 8),
                        const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.secondary),
                        ),
                        const SizedBox(width: 10),
                        Text(tr('ai_thinking'), style: const TextStyle(color: AppColors.textMuted, fontSize: 13)),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          Container(
            height: 48,
            decoration: const BoxDecoration(
              color: AppColors.surface,
              border: Border(top: BorderSide(color: AppColors.border)),
            ),
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              scrollDirection: Axis.horizontal,
              itemCount: AppConstants.aiQuickPrompts.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final prompt = AppConstants.aiQuickPrompts[index];
                return InkWell(
                  borderRadius: BorderRadius.circular(50),
                  onTap: provider.isSending ? null : () => _send(prompt),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF4FCFD),
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(color: const Color(0xFF99DBE4), width: 1.4),
                    ),
                    child: Text(
                      prompt,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF0E6371),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(
              14,
              10,
              14,
              MediaQuery.of(context).viewInsets.bottom + 14,
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _inputCtrl,
                    maxLength: 500,
                    buildCounter: (_, {required currentLength, required isFocused, maxLength}) => null,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _send(),
                    decoration: InputDecoration(
                      hintText: tr('ai_input_hint'),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(50)),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  radius: 23,
                  backgroundColor: AppColors.primary,
                  child: IconButton(
                    icon: const Icon(Icons.send_rounded, color: Colors.white, size: 20),
                    onPressed: provider.isSending ? null : _send,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _botAvatar({double size = 30}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFFD5F9FA),
        border: Border.all(color: const Color(0xFF99DBE4), width: 1.2),
      ),
      child: ClipOval(
        child: Image.asset(
          'assets/images/karnel-AI.jpg',
          fit: BoxFit.cover,
          alignment: const Alignment(0, -0.15),
        ),
      ),
    );
  }

  Widget _buildBubble(AssistantMessage msg) {
    final bubble = Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(13),
      constraints: const BoxConstraints(maxWidth: 295),
      decoration: BoxDecoration(
        color: msg.isUser
            ? AppColors.primary
            : (msg.isError ? AppColors.errorBg : AppColors.surface),
        borderRadius: BorderRadius.circular(16),
        border: msg.isUser ? null : Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (msg.steps.isNotEmpty) ...[
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: msg.steps.map((step) {
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.secondaryLight,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Text(
                    step,
                    style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, color: AppColors.secondaryDark),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 8),
          ],
          Text(
            msg.text,
            style: TextStyle(
              color: msg.isUser ? Colors.white : (msg.isError ? AppColors.error : AppColors.text),
              fontSize: 13.5,
              height: 1.45,
            ),
          ),
        ],
      ),
    );

    if (msg.isUser) {
      return Align(alignment: Alignment.centerRight, child: bubble);
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2, right: 8),
          child: _botAvatar(size: 30),
        ),
        Flexible(child: bubble),
      ],
    );
  }
}
