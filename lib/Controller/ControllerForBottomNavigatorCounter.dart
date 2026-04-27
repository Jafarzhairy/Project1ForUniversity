import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class ControllerForBottomNavigatorCounter extends GetxController {
  int currentIndex = 0;

  void changeIndex(int index) {
    currentIndex= index;
    update();
  }
}
