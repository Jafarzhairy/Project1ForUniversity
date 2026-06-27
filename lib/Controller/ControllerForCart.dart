import 'dart:async';
import 'dart:convert';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;
import 'package:ouron/Components/URLFromBackEnd.dart';
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/view/Sell.dart';

class ControllerForCart extends GetxController {
  ControllerAPI controller = Get.find<ControllerAPI>();
  Timer? _debounceTimer;
  int _pendingSteps = 0;
  String _currentAction = '';

  /// هذه الدالة يتم استدعاؤها عند كل مرة يضغط فيها المستخدم على (+) أو (-)
  void onQuantityButtonPressed({
    required String action, // 'increase' أو 'decrease'
    required List<dynamic>
    cartIds, // مصفوفة الـ IDs (تكون عنصر واحد للبيع، أو عدة عناصر للإيجار)
    required Function(int) updateUi, // دالة لتحديث الرقم في الشاشة محلياً
    required Function(String) showError, // دالة لإظهار SnackBar بالخطأ
  }) {
    // 1. معالجة حالة نادرة: إذا ضغط المستخدم (+) ثم فجأة ضغط (-) بسرعة
    // يجب أن نرسل الطلب القديم فوراً قبل البدء بجمع ضغطات الزر الجديد
    if (_currentAction.isNotEmpty && _currentAction != action) {
      _sendApiRequest(cartIds, showError, updateUi);
    }

    _currentAction = action;
    _pendingSteps++;

    // 2. التحديث المتفائل (Optimistic UI)
    // نزيد أو ننقص الرقم في الشاشة فوراً ليشعر المستخدم باستجابة فورية بدون انتظار السيرفر
    updateUi(action == 'increase' ? 1 : -1);

    // 3. إلغاء المؤقت القديم (إذا كان يعمل) وبدء مؤقت جديد لمدة نصف ثانية
    if (_debounceTimer?.isActive ?? false) {
      _debounceTimer!.cancel();
    }

    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      // إذا مرت نصف ثانية بدون أن يضغط المستخدم مجدداً، نرسل الـ API
      _sendApiRequest(cartIds, showError, updateUi);
    });
  }

  /// الدالة الخاصة بالاتصال بالباك إند
  Future<void> _sendApiRequest(
    List<dynamic> cartIds,
    Function(String) showError,
    Function(int) revertUi,
  ) async {
    if (_pendingSteps == 0) return;

    // حفظ القيم الحالية في متغيرات مؤقتة وتصفير العدادات الأساسية
    // لكي نسمح للمستخدم بالضغط مجدداً حتى أثناء انتظار استجابة السيرفر
    final int stepsToSend = _pendingSteps;
    final String actionToSend = _currentAction;

    _pendingSteps = 0;
    _currentAction = '';

    try {
      final response = await http.patch(
        Uri.parse('$urlForBack/Cart/update'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          "Authorization": "Bearer ${controller.token}",
        },
        body: jsonEncode({
          'cart_ids': cartIds,
          'action': actionToSend,
          'steps': stepsToSend, // إرسال عدد الضغطات للباك إند
        }),
      );
      if (response.statusCode == 200) {
       await controller.viewCart();
      }
      // إذا نجح الطلب (200)، لا نفعل شيئاً لأن الشاشة محدثة مسبقاً في الخطوة 2

      // إذا فشل الطلب (مثلاً الباك إند أعطانا 400 لأن المخزون نفذ)
      if (response.statusCode != 200) {
        print(controller.token);
        final errorData = jsonDecode(response.body);

        // إظهار رسالة الخطأ القادمة من الباك إند للمستخدم
        showError(errorData['message'] ?? 'حدث خطأ غير متوقع.');

        // التراجع عن التحديث المتفائل (إعادة الرقم في الشاشة لما كان عليه)
        revertUi(actionToSend == 'increase' ? -stepsToSend : stepsToSend);
      }
    } catch (e) {
      showError('مشكلة في الاتصال بالإنترنت.');
      revertUi(actionToSend == 'increase' ? -stepsToSend : stepsToSend);
    }
    update();
  }
}
