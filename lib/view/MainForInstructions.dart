import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyDrawer.dart';
import 'package:ouron/Components/appBar.dart';
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';


class MainForInstructions extends StatelessWidget {
  MainForInstructions({super.key});

  // متحكم الصفحات
  final PageController pageController = PageController();
  ControllerAPI controllerAPI = Get.find<ControllerAPI>();
  // متحكم محلي بسيط لمعرفة الصفحة الحالية وتغيير لون النقاط
  final RxInt currentIndex = 0.obs;

  final List<Widget> pages = [
    // page1(),
    // page2(),
    // page3(),
    // page4(),
    // page5(),
    // page6(),
    // page7(),
    // page8(),
    // page9(),
    // page10(),
    // page11(),
    // page12(),
    // page13(),
    // page14(),
    // page15(),
    // page16(),
    // page17(),
    // page18(),
    // page19(),
    // page20(),
  ];

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: GetBuilder<SettingsController1>(builder: (controller) => 
         Scaffold(
          backgroundColor: MyColor.homePagebackground,
          drawer: MyDrawer(),
          appBar:  MyAppBar(),
        
          body: Stack(
            children: [
              // 1. عرض الصفحات
              PageView(
                controller: pageController,
                physics: const BouncingScrollPhysics(),
                onPageChanged: (index) async {
                  // تحديث رقم الصفحة مباشرة
                  currentIndex.value = index;
                  if ( currentIndex.value == 4) {
                    await controllerAPI.getFavourits();
                  }
                },
                children: pages,
              ),
        
              // 2. مؤشر النقاط (Dots Indicator)
              Positioned(
                bottom: 20,
                left: 0,
                right: 0,
                child: Obx(
                  () => Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      pages.length,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        width: currentIndex.value == index ? 20 : 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: currentIndex.value == index
                              ? Colors.amber
                              : Colors.grey,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
        
              // 3. زر السهم للانتقال للصفحة التالية
              Positioned(
                bottom: 5,
                right: 20,
                child: Obx(
                  () => currentIndex.value < pages.length - 1
                      ? IconButton(
                          icon: const Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.amber,
                            size: 28,
                          ),
                          onPressed: () {
                            pageController.nextPage(
                              duration: const Duration(milliseconds: 400),
                              curve: Curves.easeInOut,
                            );
                          },
                        )
                      : const SizedBox.shrink(), // إخفاء الزر في آخر صفحة
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
