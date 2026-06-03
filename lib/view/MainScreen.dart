import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/state_manager.dart';
import 'package:ouron/Components/BottomNavigatorBar.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyDrawer.dart';
import 'package:ouron/Components/appBar.dart';
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/Controller/ControllerForBottomNavigatorCounter.dart';
import 'package:ouron/view/Favorite.dart';
import 'package:ouron/view/Shop.dart';
import 'package:ouron/view/Learn.dart';
import 'package:ouron/view/Rental.dart';
import 'package:ouron/view/Sell.dart';

// ignore: must_be_immutable
class Mainscreen extends StatelessWidget {
  
  Mainscreen({super.key});
  
  ControllerForBottomNavigatorCounter controllerForBottomNavigatorCounter =
      Get.put(ControllerForBottomNavigatorCounter());
        
  final List<Widget> pages = [Shop(), Learn(), Rental(), Sell(), Favorite()];
  @override
  Widget build(BuildContext context) {
    
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        backgroundColor: MyColor.homePagebackgroundInDark,
        drawer: MyDrawer(),
        appBar: const MyAppBar(),
        

        body: GetBuilder<ControllerForBottomNavigatorCounter>(
          builder: (controller) =>
              IndexedStack(index: controller.currentIndex, children: pages),
              
        ),

        bottomNavigationBar: const Bottomnavigatorbar(),
      ),
    );
  }
}
