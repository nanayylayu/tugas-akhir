import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:shared_preferences/shared_preferences.dart';
import 'harga_emas.dart'; // Pastikan file 'harga_emas.dart' ada

class Notifikasi {
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  Notifikasi();

  static Future<void> inisialisasi() async {
    final service = Notifikasi();
    await service._init();
  }

  Future<void> _init() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');

    // [PERBAIKAN] Kembalikan ke 'Darwin...' agar cocok dengan package versi baru
    const ios = DarwinInitializationSettings();

    const settings = InitializationSettings(android: android, iOS: ios);

    await _plugin.initialize(settings);
    tz.initializeTimeZones();
  }

  Future<void> jadwalkanPengingatHarian({int jam = 9, int menit = 0}) async {
    final now = tz.TZDateTime.now(tz.local);
    tz.TZDateTime scheduled = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      jam,
      menit,
    );
    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }

    await _plugin.zonedSchedule(
      0,
      'Perawatan Perhiasan',
      'Waktunya merawat perhiasanmu ✨',
      scheduled,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'orblanc',
          'Or Blanc',
          importance: Importance.max,
          priority: Priority.high,
        ),
        // [PERBAIKAN] Kembalikan ke 'Darwin...'
        iOS: DarwinNotificationDetails(),
      ),
      androidAllowWhileIdle: true,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.time,
    );
    final sp = await SharedPreferences.getInstance();
    await sp.setBool('pengingat_harian', true);
  }

  Future<void> batalkanPengingatHarian() async {
    await _plugin.cancel(0);
    final sp = await SharedPreferences.getInstance();
    await sp.setBool('pengingat_harian', false);
  }

  Future<void> cekHargaDanNotifikasi({double ambangRp = 50000}) async {
    final ounce = await HargaEmas.ambilPerOunceUSD();
    final perGram = HargaEmas.ounceKeGram(ounce);
    const defaultRate = 15500.0; // fallback IDR per USD
    final currentRp = perGram * defaultRate;
    final sp = await SharedPreferences.getInstance();
    final last = sp.getDouble('last_gold') ?? currentRp;

    if (currentRp < last - ambangRp) {
      const notificationDetails = NotificationDetails(
        android: AndroidNotificationDetails(
          'orblanc_harga',
          'Notifikasi Harga Emas',
          importance: Importance.high,
          priority: Priority.high,
        ),
        // [PERBAIKAN] Kembalikan ke 'Darwin...'
        iOS: DarwinNotificationDetails(),
      );

      await _plugin.show(
        1,
        'Harga Emas Turun',
        'Harga emas turun menjadi Rp ${currentRp.toStringAsFixed(0)}',
        notificationDetails,
      );
    }
    await sp.setDouble('last_gold', currentRp);
  }
}