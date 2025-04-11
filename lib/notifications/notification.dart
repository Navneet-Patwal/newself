import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;
class NotiService {


  final FlutterLocalNotificationsPlugin notificationsPlugin = FlutterLocalNotificationsPlugin();
  bool _isInitialized = false;
  bool get isInitialized => _isInitialized;

  Future<void> initNotifications() async {
    if (_isInitialized) return;


    tz.initializeTimeZones();
    final String currentTimeZone = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(currentTimeZone));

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


  NotificationDetails notificationDetails(String? title, String? body) {
    return NotificationDetails(
      android: AndroidNotificationDetails(
        'daily_channel_id', // Must match the channel ID
        'Daily Notifications',
        channelDescription: 'Daily Notification',
        importance: Importance.max,
        priority: Priority.high,
        largeIcon: DrawableResourceAndroidBitmap('@mipmap/ic_launcher'),
        styleInformation: BigTextStyleInformation(
          body ?? '', // Expandable content
          contentTitle: title,
          summaryText: 'Alert',
        ),
      ),
    );
  }

  Future<void> showNotification({int id = 0, String? title, String? body}) async {
    return notificationsPlugin.show(
      id,
      title,
      body,
      notificationDetails(title, body),
    );
  }

  // 🔹 Schedule notifications
  Future<void> scheduleNotifications(
      { required String title, required String body, required DateTime alert , required int uniqueId}) async {
    try {
      final String currentTimeZone = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(currentTimeZone));

      tz.TZDateTime scheduledTime = tz.TZDateTime.from(alert, tz.local);
      // int uniqueId = DateTime.now().millisecondsSinceEpoch.remainder(100000);
      await notificationsPlugin.zonedSchedule(
        uniqueId,
        title,
        body,
        scheduledTime,  // ✅ Pass the converted tz.TZDateTime
        notificationDetails(title, body),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      );

      print("✅ Notification Scheduled for: $scheduledTime");

    } catch (error) {
      print("❌ ERROR Scheduling Notification: $error");
    }
  }


  Future<void> cancelNotification(int notificationId) async {
    try {
      await notificationsPlugin.cancel(notificationId);
      print("✅ Notification with ID $notificationId has been cancelled.");
    } catch (error) {
      print("❌ ERROR Cancelling Notification: $error");
    }
  }




  Future<void> cancelAllNotifications() async {
    await notificationsPlugin.cancelAll();
  }


}



