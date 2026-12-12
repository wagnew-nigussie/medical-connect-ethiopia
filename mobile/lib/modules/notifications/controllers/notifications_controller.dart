import 'package:get/get.dart';

import '../../../../data/repositories/notifications_repository.dart';
import '../../../data/models/notification.dart';

class NotificationsController extends GetxController {
  final NotificationsRepository _notificationsRepository;

  NotificationsController(this._notificationsRepository);

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxInt currentPage = 1.obs;
  final RxBool hasMore = true.obs;
  final RxList<Notification> notifications = <Notification>[].obs;
  final RxInt unreadCount = 0.obs;
  final RxBool showUnreadOnly = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadNotifications();
    loadUnreadCount();
  }

  Future<void> loadNotifications({bool loadMore = false}) async {
    if (isLoading.value) return;

    isLoading.value = true;
    errorMessage.value = '';

    if (!loadMore) {
      currentPage.value = 1;
      notifications.clear();
      hasMore.value = true;
    }

    try {
      final response = await _notificationsRepository.getNotifications(
        page: currentPage.value,
        limit: 20,
        unreadOnly: showUnreadOnly.value,
      );

      if (response.success && response.data != null) {
        if (loadMore) {
          notifications.addAll(response.data!.items);
        } else {
          notifications.assignAll(response.data!.items);
        }
        hasMore.value = response.data!.hasNextPage;
        currentPage.value++;
      } else {
        hasMore.value = false;
      }
    } catch (e) {
      errorMessage.value = e.toString();
      hasMore.value = false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadUnreadCount() async {
    try {
      final response = await _notificationsRepository.getNotifications(
        page: 1,
        limit: 100,
      );
      if (response.success && response.data != null) {
        final items = response.data!.items;
        unreadCount.value = items.where((n) => !n.isRead).length;
        if (notifications.isEmpty) {
          notifications.assignAll(items);
        }
      }
    } catch (e) {
      // Ignore unread count errors; the list view still works.
    }
  }

  Future<void> markAsRead(String id) async {
    try {
      final response = await _notificationsRepository.markAsRead(id);
      if (response.success) {
        final index = notifications.indexWhere((n) => n.id == id);
        if (index != -1) {
          final notification = notifications[index];
          notifications[index] = Notification(
            id: notification.id,
            userId: notification.userId,
            type: notification.type,
            payload: notification.payload,
            readAt: DateTime.now(),
            sentAt: notification.sentAt,
            createdAt: notification.createdAt,
          );
          loadUnreadCount();
        }
      }
    } catch (e) {
      errorMessage.value = e.toString();
    }
  }

  Future<void> markAllAsRead() async {
    try {
      final response = await _notificationsRepository.markAllAsRead();
      if (response.success) {
        for (int i = 0; i < notifications.length; i++) {
          if (notifications[i].readAt == null) {
            final notification = notifications[i];
            notifications[i] = Notification(
              id: notification.id,
              userId: notification.userId,
              type: notification.type,
              payload: notification.payload,
              readAt: DateTime.now(),
              sentAt: notification.sentAt,
              createdAt: notification.createdAt,
            );
          }
        }
        loadUnreadCount();
      }
    } catch (e) {
      errorMessage.value = e.toString();
    }
  }

  void toggleUnreadFilter() {
    showUnreadOnly.value = !showUnreadOnly.value;
    loadNotifications();
  }

  void clearError() {
    errorMessage.value = '';
  }
}
