import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();
  static final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  static Future<void> initialize() async {
    // Initialize local notifications
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    
    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    // Initialize Firebase Messaging
    await _initializeFirebaseMessaging();
  }

  static Future<void> _initializeFirebaseMessaging() async {
    try {
      // Request permission
      NotificationSettings settings = await _firebaseMessaging.requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );

      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        debugPrint('User granted permission');
        
        // Get FCM token only if permission is granted
        try {
          String? token = await _firebaseMessaging.getToken();
          debugPrint('FCM Token: $token');
        } catch (e) {
          debugPrint('Failed to get FCM token: $e');
        }
      } else {
        debugPrint('User declined or has not accepted permission');
        return; // Exit early if permission not granted
      }

      // Handle foreground messages
      FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

      // Handle background messages
      FirebaseMessaging.onBackgroundMessage(_handleBackgroundMessage);

      // Handle notification taps when app is in background
      FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationTap);
    } catch (e) {
      debugPrint('Failed to initialize Firebase Messaging: $e');
      // Continue without Firebase Messaging if it fails
    }
  }

  static Future<void> _handleForegroundMessage(RemoteMessage message) async {
    debugPrint('Received foreground message: ${message.messageId}');
    
    // Show local notification for foreground messages
    await showLocalNotification(
      title: message.notification?.title ?? 'WeQA FinFlow',
      body: message.notification?.body ?? 'You have a new notification',
      payload: message.data.toString(),
    );
  }

  static Future<void> _handleBackgroundMessage(RemoteMessage message) async {
    debugPrint('Received background message: ${message.messageId}');
  }

  static void _handleNotificationTap(RemoteMessage message) {
    debugPrint('Notification tapped: ${message.messageId}');
    // Handle navigation based on message data
  }

  static void _onNotificationTapped(NotificationResponse response) {
    debugPrint('Local notification tapped: ${response.payload}');
    // Handle navigation based on payload
  }

  // Show local notification
  static Future<void> showLocalNotification({
    required String title,
    required String body,
    String? payload,
    int id = 0,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'weqa_finflow_channel',
      'WeQA FinFlow Notifications',
      channelDescription: 'Notifications for WeQA FinFlow app',
      importance: Importance.high,
      priority: Priority.high,
      showWhen: true,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _localNotifications.show(
      id,
      title,
      body,
      notificationDetails,
      payload: payload,
    );
  }

  // Schedule notification
  static Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
    String? payload,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'weqa_finflow_scheduled',
      'WeQA FinFlow Scheduled',
      channelDescription: 'Scheduled notifications for WeQA FinFlow',
      importance: Importance.high,
      priority: Priority.high,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _localNotifications.zonedSchedule(
      id,
      title,
      body,
      tz.TZDateTime.from(scheduledDate, tz.local),
      notificationDetails,
      payload: payload,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }

  // Budget alert notifications
  static Future<void> showBudgetAlert({
    required String category,
    required double spentAmount,
    required double budgetAmount,
    required double percentage,
  }) async {
    String title = 'Budget Alert!';
    String body = 'You\'ve spent ₹${spentAmount.toStringAsFixed(0)} '
        '(${percentage.toStringAsFixed(0)}%) of your ₹${budgetAmount.toStringAsFixed(0)} '
        '$category budget.';

    await showLocalNotification(
      title: title,
      body: body,
      payload: 'budget_alert_$category',
    );
  }

  // Goal milestone notifications
  static Future<void> showGoalMilestone({
    required String goalName,
    required double currentAmount,
    required double targetAmount,
    required double percentage,
  }) async {
    String title = 'Goal Milestone Reached!';
    String body = 'You\'ve saved ₹${currentAmount.toStringAsFixed(0)} '
        '(${percentage.toStringAsFixed(0)}%) towards your $goalName goal!';

    await showLocalNotification(
      title: title,
      body: body,
      payload: 'goal_milestone_$goalName',
    );
  }

  // Investment update notifications
  static Future<void> showInvestmentUpdate({
    required String investmentName,
    required double returns,
    required bool isPositive,
  }) async {
    String title = isPositive ? 'Investment Gains!' : 'Investment Update';
    String body = 'Your $investmentName has ${isPositive ? 'gained' : 'lost'} '
        '₹${returns.abs().toStringAsFixed(0)} today.';

    await showLocalNotification(
      title: title,
      body: body,
      payload: 'investment_update_$investmentName',
    );
  }

  // Monthly summary notification
  static Future<void> showMonthlySummary({
    required double totalExpenses,
    required double totalIncome,
    required double savings,
  }) async {
    String title = 'Monthly Summary';
    String body = 'This month: Expenses ₹${totalExpenses.toStringAsFixed(0)}, '
        'Savings ₹${savings.toStringAsFixed(0)}';

    await showLocalNotification(
      title: title,
      body: body,
      payload: 'monthly_summary',
    );
  }

  // Cancel notification
  static Future<void> cancelNotification(int id) async {
    await _localNotifications.cancel(id);
  }

  // Cancel all notifications
  static Future<void> cancelAllNotifications() async {
    await _localNotifications.cancelAll();
  }

  // Check notification permissions
  static Future<bool> areNotificationsEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('notifications_enabled') ?? true;
  }

  // Enable/disable notifications
  static Future<void> setNotificationsEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('notifications_enabled', enabled);
  }

  // Get FCM token
  static Future<String?> getFCMToken() async {
    return await _firebaseMessaging.getToken();
  }

  // Subscribe to topic
  static Future<void> subscribeToTopic(String topic) async {
    await _firebaseMessaging.subscribeToTopic(topic);
  }

  // Unsubscribe from topic
  static Future<void> unsubscribeFromTopic(String topic) async {
    await _firebaseMessaging.unsubscribeFromTopic(topic);
  }
}