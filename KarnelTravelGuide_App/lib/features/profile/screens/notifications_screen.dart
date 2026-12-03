import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/route_names.dart';
import '../../../app/theme.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/utils/helpers.dart';
import '../../../shared/widgets/empty_state_widget.dart';
import '../../../shared/widgets/error_state_widget.dart';
import '../../../shared/widgets/loading_widget.dart';
import '../../../shared/widgets/pagination_bar.dart';
import '../../auth/providers/auth_provider.dart';
import '../providers/notifications_provider.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  static const int _pageSize = 10;
  static const _filters = ['ALL', 'BOOKING', 'PAYMENT', 'PROMOTION', 'SYSTEM'];
  final _scrollCtrl = ScrollController();
  int _currentPage = 1;

  @override
  void dispose() {
    _scrollCtrl.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (context.read<AuthProvider>().isAuthenticated) {
        context.read<NotificationsProvider>().loadNotifications();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final provider = context.watch<NotificationsProvider>();
    final tr = context.tr;

    if (!auth.isAuthenticated) {
      return Scaffold(
        appBar: AppBar(title: Text(tr('notifications'))),
        body: EmptyStateWidget(
          icon: Icons.notifications_off_outlined,
          title: tr('sign_in_notifications_title'),
          subtitle: tr('sign_in_notifications_sub'),
          actionLabel: tr('sign_in'),
          onAction: () => Navigator.pushNamed(context, AppRoutes.login),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('${tr('notifications')} (${provider.unreadCount})'),
        actions: [
          if (provider.unreadCount > 0)
            TextButton(
              onPressed: provider.markAllAsRead,
              child: Text(tr('mark_all_read')),
            ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 48,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              scrollDirection: Axis.horizontal,
              itemCount: _filters.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final type = _filters[index];
                final selected = provider.selectedType == type;
                return ChoiceChip(
                  label: Text(type[0] + type.substring(1).toLowerCase()),
                  selected: selected,
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : AppColors.text,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                  onSelected: (_) => provider.setFilterType(type),
                );
              },
            ),
          ),
          Expanded(
            child: provider.isLoading
                ? LoadingWidget(message: tr('loading_notifications'))
                : provider.error != null
                    ? ErrorStateWidget(message: provider.error!, onRetry: provider.loadNotifications)
                    : provider.items.isEmpty
                        ? EmptyStateWidget(
                            icon: Icons.notifications_none_rounded,
                            title: tr('no_notifications_title'),
                            subtitle: tr('no_notifications_sub'),
                          )
                        : RefreshIndicator(
                            onRefresh: provider.loadNotifications,
                            child: Builder(
                              builder: (context) {
                                final totalItems = provider.items.length;
                                final totalPages = (totalItems / _pageSize).ceil().clamp(1, 9999);
                                final safePage = _currentPage.clamp(1, totalPages);
                                final start = (safePage - 1) * _pageSize;
                                final pageItems = provider.items.skip(start).take(_pageSize).toList();
                                final hasPagination = totalItems > _pageSize;

                                return ListView.separated(
                                  controller: _scrollCtrl,
                                  padding: const EdgeInsets.all(16),
                                  itemCount: pageItems.length + (hasPagination ? 1 : 0),
                                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                                  itemBuilder: (context, index) {
                                    if (hasPagination && index == pageItems.length) {
                                      return PaginationBar(
                                        currentPage: safePage,
                                        totalItems: totalItems,
                                        pageSize: _pageSize,
                                        onPageChanged: (page) {
                                          setState(() => _currentPage = page);
                                          if (_scrollCtrl.hasClients) {
                                            _scrollCtrl.animateTo(0, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
                                          }
                                        },
                                      );
                                    }
                                    final item = pageItems[index];
                                    return Card(
                                  color: item.isRead ? AppColors.surface : AppColors.primaryLight.withValues(alpha: 0.45),
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(16),
                                    onTap: () {
                                      if (!item.isRead) {
                                        provider.markAsRead(item.notificationId);
                                      }
                                      if (item.notificationType.toUpperCase() == 'BOOKING' &&
                                          item.referenceId != null &&
                                          item.referenceId!.isNotEmpty) {
                                        Navigator.pushNamed(
                                          context,
                                          AppRoutes.voucher,
                                          arguments: item.referenceId,
                                        );
                                      }
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(14),
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                              color: item.isRead ? AppColors.softSection : AppColors.secondaryLight,
                                              borderRadius: BorderRadius.circular(12),
                                            ),
                                            child: Icon(
                                              item.notificationType.toUpperCase() == 'BOOKING'
                                                  ? Icons.confirmation_number_outlined
                                                  : item.notificationType.toUpperCase() == 'PROMOTION'
                                                      ? Icons.local_offer_outlined
                                                      : Icons.notifications_active_outlined,
                                              color: AppColors.primary,
                                              size: 20,
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        item.title,
                                                        style: TextStyle(
                                                          fontWeight: item.isRead ? FontWeight.w600 : FontWeight.w700,
                                                          color: AppColors.primary,
                                                          fontSize: 14.5,
                                                        ),
                                                      ),
                                                    ),
                                                    if (!item.isRead)
                                                      Container(
                                                        width: 8,
                                                        height: 8,
                                                        decoration: const BoxDecoration(
                                                          color: AppColors.secondary,
                                                          shape: BoxShape.circle,
                                                        ),
                                                      ),
                                                  ],
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  item.message,
                                                  style: const TextStyle(color: AppColors.text, fontSize: 13, height: 1.4),
                                                ),
                                                const SizedBox(height: 6),
                                                Text(
                                                  '${item.notificationType} • ${AppHelpers.formatDateTime(item.createdAt)}',
                                                  style: const TextStyle(color: AppColors.textMuted, fontSize: 11.5),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  );
                                },
                              );
                            },
                          ),
                        ),
          ),
        ],
      ),
    );
  }
}
