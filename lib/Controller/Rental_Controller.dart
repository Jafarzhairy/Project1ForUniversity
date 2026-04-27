import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class RentalController extends GetxController {
  List<String> ButtonName = ["Daily", "Weekly", "Monthly"];
  List<bool> ButtonSelected = [true, false, false];

  bool isExpanded = false;

  void toggleExpanded() {
    isExpanded = !isExpanded;
    update();
  }

  void SelectButton(int index) {
    ButtonSelected = List.filled(3, false);
    ButtonSelected[index] = true;
    update();
  }
}
