import 'dart:async';
import 'package:get/get.dart';
import 'package:ouron/view/Shared_Pref.dart'; // تأكد إن مسار كلاسك صح

class TimerController extends GetxController {
  Map<int, DateTime> targetTimes = {};
  RxMap<int, String> formattedRemainingTimes = <int, String>{}.obs;
  Timer? _masterTimer;

  void initTimerForOrder(
    int orderIndex,
    String timeFromBackend,
    String status,
  ) {
    // 🌟 1. الضربة القاضية للفخ: مننضف الكلمة من أي مسافة ومنحولها لحرف صغير!
    String cleanStatus = status.toLowerCase().replaceAll(' ', '');

    // إذا الحالة مو onway (مثلاً reached أو pending)، منوقف العداد ومنحطه صفار
    if (cleanStatus != "onway") {
      formattedRemainingTimes[orderIndex] = "00:00";
      return;
    }

    // 🌟 2. استلام الوقت (إذا كان تاريخ كامل من السوكيت أو مدة من الـ API)
    if (timeFromBackend.contains('-')) {
      // إذا الوقت فيو "-" معناه هاد التاريخ الكامل اللي بعتناه من السوكيت
      targetTimes[orderIndex] = DateTime.parse(timeFromBackend);

      // منسيفه بالذاكرة مشان لو طلع من التطبيق ورجع يضل شغال
      Shared_Pred.setStringData(
        key: 'order_time_$orderIndex',
        value: targetTimes[orderIndex]!.toIso8601String(),
      );
    } else if (!targetTimes.containsKey(orderIndex)) {
      // هاد الكود القديم تبعك بيشتغل بحال إجا الوقت 00:10:00 من الـ API العادي
      String? savedTimeStr = Shared_Pred.getStringData(
        key: 'order_time_$orderIndex',
      );

      if (savedTimeStr != null && savedTimeStr.isNotEmpty) {
        targetTimes[orderIndex] = DateTime.parse(savedTimeStr);
      } else {
        Duration initialDuration = _parseBackendTime(timeFromBackend);
        targetTimes[orderIndex] = DateTime.now().add(initialDuration);

        Shared_Pred.setStringData(
          key: 'order_time_$orderIndex',
          value: targetTimes[orderIndex]!.toIso8601String(),
        );
      }
    }

    _startMasterTimer();
    _updateRemainingTimeFor(orderIndex);
  }

  void _startMasterTimer() {
    if (_masterTimer != null && _masterTimer!.isActive) return;

    _masterTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      for (var index in targetTimes.keys.toList()) {
        _updateRemainingTimeFor(index);
      }
    });
  }

  void _updateRemainingTimeFor(int index) {
    if (!targetTimes.containsKey(index)) return;

    DateTime target = targetTimes[index]!;
    Duration remaining = target.difference(DateTime.now());

    if (remaining.inSeconds > 0) {
      formattedRemainingTimes[index] = _formatDuration(remaining);
    } else {
      if (formattedRemainingTimes[index] != "00:00") {
        formattedRemainingTimes[index] = "00:00";
      }
    }
  }

  // 🌟 هي هي الدالة المحدثة مكان القديمة 🌟
  Duration _parseBackendTime(String timeStr) {
    try {
      List<String> parts = timeStr.split(':');

      if (parts.length == 3) {
        // إذا الباك إند بعت (ساعات:دقائق:ثواني)
        return Duration(
          hours: int.parse(parts[0]),
          minutes: int.parse(parts[1]),
          seconds: int.parse(parts[2]),
        );
      } else if (parts.length == 2) {
        // إذا الباك إند بعت (دقائق:ثواني)
        return Duration(
          minutes: int.parse(parts[0]),
          seconds: int.parse(parts[1]),
        );
      } else if (parts.length == 1) {
        // إذا الباك إند بعت (دقائق فقط)
        return Duration(minutes: int.parse(parts[0]));
      }
    } catch (e) {
      print("خطأ في قراءة الوقت: $e");
    }
    // وقت افتراضي بحال فشل التحويل
    return const Duration(minutes: 30);
  }

  String _formatDuration(Duration duration) {
    String hours = duration.inHours.toString().padLeft(2, '0');
    String minutes = duration.inMinutes
        .remainder(60)
        .toString()
        .padLeft(2, '0');
    String seconds = duration.inSeconds
        .remainder(60)
        .toString()
        .padLeft(2, '0');

    return duration.inHours > 0
        ? "$hours:$minutes:$seconds"
        : "$minutes:$seconds";
  }

  @override
  void onClose() {
    _masterTimer?.cancel();
    super.onClose();
  }
}
