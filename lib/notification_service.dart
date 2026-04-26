import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final _notifications = FlutterLocalNotificationsPlugin();
  static Future init() async {
    const android = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    ); //sets app icon for notification.
    const settings = InitializationSettings(
      android: android,
    ); // settting for android.
    await _notifications.initialize(
      settings,
    ); //actually start the notification system
  }

  static Future show(String title, String body) async {
    const androidDetails = AndroidNotificationDetails(
      'geo_channels',
      "Geofence Alerts",
      importance: Importance.max, //show immediately
      priority: Priority.high, // show on top
    );
    const details = NotificationDetails(
      android: androidDetails,
    ); //wrap all android settings into one object.
    _notifications.show(0, title, body, details);
  }
}
