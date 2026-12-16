import 'package:flutter/material.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'package:get/get.dart';
import '../controllers/notifications_controller.dart';

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    final notificationsController = Get.find<NotificationsController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.notifications),
        actions: [
          Obx(() => notificationsController.unreadCount.value > 0
              ? TextButton.icon(
                  onPressed: () => notificationsController.markAllAsRead(),
                  icon: const Icon(Icons.done_all, size: 18),
                  label: Text(AppLocalizations.of(context)!.markAllRead),
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFF006D77),
                  ),
                )
              : const SizedBox.shrink()),
          Obx(() => PopupMenuButton<bool>(
            initialValue: notificationsController.showUnreadOnly.value,
            onSelected: (value) {
              notificationsController.showUnreadOnly.value = value;
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: false, child: Text('All Notifications')),
              const PopupMenuItem(value: true, child: Text('Unread Only')),
            ],
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Icon(
                notificationsController.showUnreadOnly.value 
                    ? Icons.filter_alt 
                    : Icons.filter_alt_outlined,
                color: notificationsController.showUnreadOnly.value 
                    ? const Color(0xFF006D77) 
                    : null,
              ),
            ),
          )),
        ],
      ),
      body: Obx(() {
        if (notificationsController.isLoading.value && notificationsController.notifications.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (notificationsController.notifications.isEmpty) {
          return RefreshIndicator(
            onRefresh: () => notificationsController.loadNotifications(),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.7,
                child: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.notifications_none, size: 64, color: Color(0xFF9E9E9E)),
                      SizedBox(height: 16),
                      Text(
                        'No notifications',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'You\'re all caught up!',
                        style: TextStyle(color: Color(0xFF757575)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () => notificationsController.loadNotifications(),
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: notificationsController.notifications.length + 
                (notificationsController.hasMore.value ? 1 : 0),
            itemBuilder: (context, index) {
              if (index == notificationsController.notifications.length) {
                if (notificationsController.hasMore.value) {
                  notificationsController.loadNotifications(loadMore: true);
                  return const Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                return const SizedBox.shrink();
              }
              final notification = notificationsController.notifications[index];
              return _NotificationCard(
                notification: notification,
                onTap: () => notificationsController.markAsRead(notification.id),
              );
            },
          ),
        );
      }),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  final dynamic notification;
  final VoidCallback onTap;

  const _NotificationCard({
    required this.notification,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: notification.isRead ? Colors.white : const Color(0xFF006D77).withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: notification.isRead ? const Color(0xFFE0E0E0) : const Color(0xFF006D77).withOpacity(0.3),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _getNotificationColor(notification.type).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  _getNotificationIcon(notification.type),
                  color: _getNotificationColor(notification.type),
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            notification.title,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: notification.isRead ? FontWeight.w500 : FontWeight.w700,
                              color: const Color(0xFF1C1B1F),
                            ),
                          ),
                        ),
                        if (!notification.isRead)
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: Color(0xFF006D77),
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      notification.body,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF4A4A4A),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _formatTime(notification.createdAt),
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF757575),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getNotificationColor(String type) {
    switch (type) {
      case 'appointment_approved':
      case 'appointment_completed':
        return const Color(0xFF388E3C);
      case 'appointment_rejected':
      case 'appointment_cancelled':
      case 'appointment_no_show':
        return const Color(0xFFD32F2F);
      case 'appointment_requested':
      case 'appointment_rescheduled':
      case 'appointment_reminder':
        return const Color(0xFF1976D2);
      case 'review_received':
        return const Color(0xFF006D77);
      case 'complaint_filed':
      case 'complaint_resolved':
        return const Color(0xFFF57C00);
      case 'verification_status_changed':
        return const Color(0xFF7B1FA2);
      default:
        return const Color(0xFF006D77);
    }
  }

  IconData _getNotificationIcon(String type) {
    switch (type) {
      case 'appointment_approved':
      case 'appointment_completed':
        return Icons.check_circle;
      case 'appointment_rejected':
      case 'appointment_cancelled':
      case 'appointment_no_show':
        return Icons.cancel;
      case 'appointment_requested':
      case 'appointment_rescheduled':
      case 'appointment_reminder':
        return Icons.calendar_today;
      case 'review_received':
        return Icons.star;
      case 'complaint_filed':
      case 'complaint_resolved':
        return Icons.report;
      case 'verification_status_changed':
        return Icons.verified_user;
      default:
        return Icons.notifications;
    }
  }

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
    }
  }
}