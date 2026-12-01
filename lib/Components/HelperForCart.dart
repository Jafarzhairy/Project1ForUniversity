import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/Controller/ControllerForCart.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';
import 'package:ouron/view/Cart.dart';
import 'package:ouron/Components/ForCart.dart/CartSummaryBox.dart';

class Helperforcart extends StatefulWidget {
  final String image;
  final String name;
  final double price;
  int index = 0;
  List<dynamic> id;
  int counter;
  num? itemsCount;
  Helperforcart({
    super.key,
    required this.image,
    required this.name,
    required this.price,
    required this.index,
    required this.id,
    required this.counter,
    required this.itemsCount,
  });

  @override
  State<Helperforcart> createState() => _HelperforcartState();
}

class _HelperforcartState extends State<Helperforcart> {
  ControllerForCart controllerforcart = Get.put(ControllerForCart());
  ControllerAPI controllerAPI = Get.find<ControllerAPI>();
  late int currentCounter;
  @override
  void initState() {
    super.initState();
    currentCounter = widget.counter;
  }

  @override
  void didUpdateWidget(covariant Helperforcart oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.counter != widget.counter) {
      setState(() {
        currentCounter = widget.counter;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsController1>(builder: (controller) => 
     Container(
        margin: EdgeInsets.only(left: 24.w, right: 4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30.h),
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Color(0xffD4AF37),
                    offset: Offset(6, 6),
      
                    blurRadius: 10,
                  ),
                ],
                borderRadius: BorderRadius.all(Radius.circular(12.r)),
                border: Border.all(color: Color(0xffD4AF37), width: 0.5.w),
              ),
              height: 342.h,
              width: 342.w,
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.all(Radius.circular(12.r)),
                child: Image.network(widget.image, fit: BoxFit.cover),
              ),
            ),
            SizedBox(height: 10.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyText(
                  yourtext: widget.name,
                  fontFamily: "EB Garamond",
                  fontStyle: FontStyle.normal,
                  textColor: MyColor.colorForTitleInFavorite,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w200,
                ),
                IconButton(
                  onPressed: () {
                    controllerAPI.deleteItem(widget.id);
                  },
                  icon: Icon(Icons.delete_forever, color: Color(0xffD4AF37)),
                ),
              ],
            ),
            MyText(
              yourtext: "\$${widget.price}",
              fontFamily: "EB Garamond",
              fontStyle: FontStyle.normal,
              textColor: Color(0xffD4AF37),
              fontSize: 20.sp,
              fontWeight: FontWeight.w200,
            ),
            SizedBox(height: 20.h),
            Container(
              height: 50.h,
              width: 120.w,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey, width: 0.5.w),
                borderRadius: BorderRadius.all(Radius.circular(20.r)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  GetBuilder<ControllerForCart>(
                    builder: (controller) => IconButton(
                      padding: EdgeInsets.zero,
                      constraints: BoxConstraints(),
                      icon: Icon(Icons.add),
                      onPressed: () {
                        if (currentCounter < (widget.itemsCount ?? 0)) {
                          print(widget.id);
                          print(
                            "7777777777777777777777777777777777777777777777777777777777777777777777777777777777",
                          );
                          controller.onQuantityButtonPressed(
                            action: 'increase',
                            cartIds: widget.id, // أو مصفوفة كاملة إذا كان إيجار
                            updateUi: (change) {
                              setState(() {
                                currentCounter += 1;
                              });
                            },
                            showError: (errorMessage) {
                              // عرض رسالة الباك إند في حالة الخطأ (مثل "الكمية غير متوفرة")
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(errorMessage)),
                              );
                            },
                          );
                        } else {
                          Get.snackbar(
                            "warning",
                            "you can not increase becouse we only have ${widget.itemsCount}",
                            backgroundColor: const Color.fromARGB(
                              255,
                              218,
                              76,
                              65,
                            ),
                          );
                        }
                      },
                    ),
                  ),
                  SizedBox(width: 5.w),
      
                  // 🟡 عرض الرقم
                  MyText(
                    // 👈 هون التعديل السحري لحماية الكود من الكراش
                    yourtext: "$currentCounter",
      
                    fontFamily: "EB Garamond",
                    fontStyle: FontStyle.normal,
                    textColor: MyColor.colorForTitleInFavorite,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w300,
                  ),
      
                  GetBuilder<ControllerForCart>(
                    builder: (controller) => IconButton(
                      padding: EdgeInsets.zero,
                      constraints: BoxConstraints(),
                      icon: Icon(Icons.remove),
                      onPressed: () {
                        if (currentCounter > 1) {
                          print("==============================================");
                          print(widget.id);
                          print(
                            "7777777777777777777777777777777777777777777777777777777777777777777777777777777777",
                          );
                          // print(widget.counter);
                          controller.onQuantityButtonPressed(
                            action: 'decrease',
                            cartIds: widget.id, // أو مصفوفة كاملة إذا كان إيجار
                            updateUi: (change) {
                              setState(() {
                                // تحديث الكمية المعروضة في الشاشة فورا
                                currentCounter -= 1;
                                print(widget.counter);
                                print("---------------------------------");
                              });
                            },
                            showError: (errorMessage) {
                              // عرض رسالة الباك إند في حالة الخطأ (مثل "الكمية غير متوفرة")
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(errorMessage)),
                              );
                            },
                          );
                        } else {
                          Get.snackbar(
                            "warning",
                            "if you want to delete use icon on the right you can not let it 0",
                            backgroundColor: const Color.fromARGB(
                              255,
                              218,
                              76,
                              65,
                            ),
                          );
                        }
                      },
                    ),
                  ),
                  SizedBox(width: 5.w),
                ],
              ),
            ),
            SizedBox(height: 20.h),
           
          ],
        ),
        
      ),
    );
  }
}
