import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotiService {
  final FlutterLocalNotificationsPlugin notificationsPlugin = FlutterLocalNotificationsPlugin();
  bool _isInitialized = false;
  bool get isInitialized => _isInitialized;

  Future<void> initNotifications() async {
    if (_isInitialized) return;

    const AndroidInitializationSettings initAndroidSettings =
    AndroidInitializationSettings("@mipmap/ic_launcher");

    const InitializationSettings initSettings =
    InitializationSettings(android: initAndroidSettings);

    await notificationsPlugin.initialize(initSettings);

    // 🔹 CREATE NOTIFICATION CHANNEL
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'daily_channel_id', // Channel ID
      'Daily Notifications', // Channel Name
      description: 'Daily Notification', // Channel Description
      importance: Importance.max,
    );

    final androidPlugin = notificationsPlugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();

    if (androidPlugin != null) {
      await androidPlugin.createNotificationChannel(channel);
    }

    _isInitialized = true;
  }

  NotificationDetails notificationDetails() {
    return const NotificationDetails(
      android: AndroidNotificationDetails(
        'daily_channel_id', // Must match the channel ID
        'Daily Notifications',
        channelDescription: 'Daily Notification',
        importance: Importance.max,
        priority: Priority.high,
      ),
    );
  }

  Future<void> showNotification({int id = 0, String? title, String? body}) async {
    return notificationsPlugin.show(
      id,
      title,
      body,
      notificationDetails(),
    );
  }
}
