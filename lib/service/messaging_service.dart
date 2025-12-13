import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_local_notifications_windows/flutter_local_notifications_windows.dart';

class NotificationService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications =
  FlutterLocalNotificationsPlugin();

  Timer? _timer;

  Future<void> init() async {
    await _messaging.requestPermission();

    // Android settings
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');

    // Windows settings
    const windowsSettings = WindowsInitializationSettings(
      appName: 'Meal App',
      appUserModelId: 'com.example.meal_app',
      guid: 'e7b3f9b1-2a4c-4a87-8a3b-5f12d9c8a1f0',
    );

    // Initialization for all platforms
    const settings = InitializationSettings(
      android: androidSettings,
      windows: windowsSettings,
    );

    await _localNotifications.initialize(
      settings,
      onDidReceiveNotificationResponse: (response) {},
    );

    // Firebase foreground message listener
    FirebaseMessaging.onMessage.listen((message) {
      _localNotifications.show(
        0,
        message.notification?.title,
        message.notification?.body,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'daily_recipe',
            'Daily Recipe',
            importance: Importance.max,
          ),
          windows: WindowsNotificationDetails(),
        ),
      );
    });

    // 🔹 Start test notification every 60 seconds
    _startPeriodicTestNotifications();
  }

  void _startPeriodicTestNotifications() {
    _timer?.cancel();

    _timer = Timer.periodic(
      const Duration(seconds: 5),
          (_) {
            print('Timer tick');
            _localNotifications.show(
          1,
          'Meal App',
          'Local notification every 60 seconds',
          const NotificationDetails(
            android: AndroidNotificationDetails(
              'test',
              'Test',
              importance: Importance.max,
            ),
            windows: WindowsNotificationDetails(),
          ),
        );
      },
    );
  }

  void dispose() {
    _timer?.cancel();
  }
}
