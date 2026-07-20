import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../../constants/app_constants.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:uuid/uuid.dart';
import 'package:firebase_core/firebase_core.dart';

import 'di.dart';

/// ------------------------------------------------------------
/// ✅ Top-level background handler — required by Firebase
/// ------------------------------------------------------------
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  log("📩 [Background] Title: ${message.notification?.title ?? ''}");
  log("📩 [Background] Body: ${message.notification?.body ?? ''}");
  log("📩 [Background] Data: ${message.data}");
}

/// ------------------------------------------------------------
/// ✅ NotificationService Class
/// ------------------------------------------------------------
class NotificationService {
  final _firebaseMessaging = FirebaseMessaging.instance;

  final _androidChannel = const AndroidNotificationChannel(
    'high_importance_channel',
    'High Importance Notifications',
    description: "Used for important notifications",
    importance: Importance.max,
  );

  final _localNotification = FlutterLocalNotificationsPlugin();

  /// ------------------------------------------------------------
  /// Handle messages when app is opened or launched from notification
  /// ------------------------------------------------------------
  void handleMessage(RemoteMessage? message) {
    if (message == null) return;
    log("📨 Notification clicked → ${message.data}");
  }

  /// ------------------------------------------------------------
  /// Initialize local notifications
  /// ------------------------------------------------------------
  Future<void> initLocalNotification() async {
    const ios = DarwinInitializationSettings();
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: android, iOS: ios);

    await _localNotification.initialize(
      settings,
      onDidReceiveNotificationResponse: (payload) {
        try {
          final message =
          RemoteMessage.fromMap(jsonDecode(payload.payload.toString()));
          handleMessage(message);
        } catch (e) {
          log("⚠️ Error decoding payload: $e");
        }
      },
    );

    final platform = _localNotification.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    await platform?.createNotificationChannel(_androidChannel);
  }

  /// ------------------------------------------------------------
  /// Initialize Firebase push notification logic
  /// ------------------------------------------------------------
  Future<void> initPushNotification() async {
    // Configure presentation options for iOS foreground notifications
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    // Handle notification when the app is launched from a terminated state
    FirebaseMessaging.instance.getInitialMessage().then(handleMessage);

    // When the app is opened from a background notification
    FirebaseMessaging.onMessageOpenedApp.listen(handleMessage);

    // Foreground messages
    FirebaseMessaging.onMessage.listen((message) {
      final notification = message.notification;
      if (notification != null) {
        _localNotification.show(
          notification.hashCode,
          notification.title,
          notification.body,
          NotificationDetails(
            android: AndroidNotificationDetails(
              _androidChannel.id,
              _androidChannel.name,
              channelDescription: _androidChannel.description,
              icon: '@mipmap/ic_launcher',
              importance: Importance.max,
              priority: Priority.high,
            ),
            iOS: const DarwinNotificationDetails(),
          ),
          payload: jsonEncode(message.data),
        );
      }
    });
  }

  /// ------------------------------------------------------------
  /// Initialize Notification service — called from main()
  /// ------------------------------------------------------------
  Future<void> initNotification() async {
    try {
      // Request permission
      await _firebaseMessaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      // Get FCM token and device ID
      String? fcmToken = await _firebaseMessaging.getToken();
      final deviceInfo = DeviceInfoPlugin();
      String? deviceId;

      if (Platform.isIOS) {
        final iosInfo = await deviceInfo.iosInfo;
        deviceId = iosInfo.identifierForVendor;
      } else {
        final androidInfo = await deviceInfo.androidInfo;
        deviceId = androidInfo.id;
      }

      deviceId ??= const Uuid().v4(); // fallback unique ID

      // Save locally
      appData.write(kKeyFCMToken, fcmToken);
      appData.write(kKeyDeviceID, deviceId);

      log("✅ FCM Token: $fcmToken");
      log("✅ Device ID: $deviceId");
    } catch (e) {
      log("❌ Error initializing notifications: $e");
    }

    // Initialize listeners
    await initPushNotification();
    await initLocalNotification();
  }
}
