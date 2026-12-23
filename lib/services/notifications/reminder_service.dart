import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

/// The daily "log your day" reminder.
abstract interface class ReminderService {
  /// Sets up the plugin. Call once at startup.
  Future<void> init();

  /// Asks for notification permission (Android 13+, iOS). True if granted.
  Future<bool> requestPermission();

  /// Shows the reminder every day at [minutes] after local midnight,
  /// replacing any earlier schedule.
  Future<void> scheduleDaily(int minutes);

  Future<void> cancel();
}

/// [ReminderService] backed by flutter_local_notifications.
class LocalReminderService implements ReminderService {
  LocalReminderService([FlutterLocalNotificationsPlugin? plugin])
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;
  bool _ready = false;

  static const int _id = 1;

  /// Only phones get reminders.
  static bool get supported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  @override
  Future<void> init() async {
    if (!supported || _ready) return;
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
    );
    _ready = true;
  }

  @override
  Future<bool> requestPermission() async {
    if (!supported) return false;
    await init();
    if (defaultTargetPlatform == TargetPlatform.android) {
      return await _plugin
              .resolvePlatformSpecificImplementation<
                AndroidFlutterLocalNotificationsPlugin
              >()
              ?.requestNotificationsPermission() ??
          false;
    }
    return await _plugin
            .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin
            >()
            ?.requestPermissions(alert: true, sound: true) ??
        false;
  }

  /// Next time [minutes] after midnight occurs, from [now].
  @visibleForTesting
  static DateTime nextAt(int minutes, DateTime now) {
    DateTime at = DateTime(
      now.year,
      now.month,
      now.day,
      minutes ~/ 60,
      minutes % 60,
    );
    if (!at.isAfter(now)) {
      at = DateTime(at.year, at.month, at.day + 1, at.hour, at.minute);
    }
    return at;
  }

  @override
  Future<void> scheduleDaily(int minutes) async {
    if (!supported) return;
    await init();
    await _plugin.cancel(id: _id);
    // Scheduled in UTC: the plugin passes the zone's name to the OS, which
    // needs a real zone id, and fixed offsets like +5:45 have none. The
    // schedule is renewed on every app start, so DST shifts catch up.
    final DateTime at = nextAt(minutes, DateTime.now()).toUtc();
    await _plugin.zonedSchedule(
      id: _id,
      title: 'How did today go?',
      body: 'Take ten seconds to log what you spent.',
      scheduledDate: tz.TZDateTime(
        tz.UTC,
        at.year,
        at.month,
        at.day,
        at.hour,
        at.minute,
      ),
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'daily_reminder',
          'Daily reminder',
          channelDescription: 'A nudge each day to log your spending.',
        ),
        iOS: DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  @override
  Future<void> cancel() async {
    if (!supported) return;
    await init();
    await _plugin.cancel(id: _id);
  }
}
