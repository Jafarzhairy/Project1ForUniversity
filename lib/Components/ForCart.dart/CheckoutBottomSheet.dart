import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/RadioList.dart';
import 'package:ouron/Components/appTextFieldInSell.dart';
import 'package:ouron/Components/textFormField.dart';
import 'package:ouron/Controller/ControllerAPI.dart';

import 'package:ouron/Controller/ControllerToSummaryCart.dart';

class CheckoutBottomSheet {
  static void show(BuildContext context) {
    ControllerAPI controllerAPI = Get.find<ControllerAPI>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.grey.shade900,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 16.r,
          right: 16.r,
          top: 16.r,
        ),
        // 🌟 التعديل السحري هون: ضفنا init لحتى يتعرف على الكونترولر ومباشرة يشتغل بدون شاشة حمراء
        child: GetBuilder<CartCheckoutController>(
          init: CartCheckoutController(),
          builder: (controller) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: MyText(
                    yourtext: "24".tr,
                    fontFamily: "Manrope",
                    textColor: MyColor.colorForBellowInCart,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.normal,
                  ),
                ),
                SizedBox(height: 20.h),

                // خيار التوصيل 1
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Radiolist(
                    number: 1,
                    groupValue: controller.deliveryMethod,
                    onChanged: (val) => controller.changeDeliveryMethod(val!),
                  ),
                  title: MyText(
                    yourtext: "25".tr,
                    fontFamily: "Manrope",
                    textColor: MyColor.colorForBellowInCart,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    fontStyle: FontStyle.normal,
                  ),
                ),

                // خيار الاستلام 2
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Radiolist(
                    number: 2,
                    groupValue: controller.deliveryMethod,
                    onChanged: (val) => controller.changeDeliveryMethod(val!),
                  ),
                  title: MyText(
                    yourtext: "26".tr,
                    fontFamily: "Manrope",
                    textColor: MyColor.colorForBellowInCart,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    fontStyle: FontStyle.normal,
                  ),
                ),
                SizedBox(height: 15.h),

                // الحقول حسب الخيار
                if (controller.deliveryMethod == 1)
                  textFormField(
                    hint: "27".tr,
                    controller: controller.siteController,
                    fontSize: 14.sp,
                    height: 60.h,
                    width: double.infinity,
                    color: MyColor.colorForBellowInCart,
                    key1: controller.siteKey,
                  )
                else
                  Column(
                    children: [
                      AppTextFieldInSell(
                        textEditingController: controller.govController,
                        title: "28".tr,
                        hint: "29".tr,
                        isReadOnly: true,
                        onTextFieldTap: () {
                          _showSelectionList(context, controller.governorates, (
                            selected,
                          ) {
                            controller.selectGovernorate(selected);
                          });
                        },
                      ),
                      SizedBox(height: 10.h),
                      AppTextFieldInSell(
                        textEditingController: controller.officeController,
                        title: "30".tr,
                        hint: "31".tr,
                        isReadOnly: true,
                        onTextFieldTap: () {
                          if (!controller.isGovernorateSelected) {
                            Get.snackbar(
                              "32".tr,
                              "33".tr,
                              backgroundColor: Colors.redAccent,
                              colorText: Colors.white,
                            );
                            return;
                          }
                          // جلب المكاتب حسب المحافظة
                          List<String> offices = controller.getOfficesForGov(
                            controller.govController.text,
                          );
                          _showSelectionList(context, offices, (selected) {
                            controller.selectOffice(selected);
                          });
                        },
                      ),
                    ],
                  ),

                SizedBox(height: 30.h),

                // أزرار التأكيد
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(
                        "34".tr,
                        style: TextStyle(
                          color: MyColor.colorForBellowInCart,
                          fontSize: 16.sp,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () async {
                        // 🌟 هون ضيف كود الدفع تبعك
                        Get.back();
                        await controllerAPI.buyingCart(controller.govController.text, controller.officeController.text);
                      },
                      child: Text(
                        "35".tr,
                        style: TextStyle(
                          color: const Color(0xffD4AF37),
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 60.h),
              ],
            );
          },
        ),
      ),
    );
  }

  // 🌟 دالة مساعدة لفتح القوائم بشكل نظيف جداً
  static void _showSelectionList(
    BuildContext context,
    List<String> items,
    Function(String) onSelect,
  ) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
            color: const Color.fromARGB(255, 50, 45, 45),
          ),
          padding: EdgeInsets.all(16.r),
          child: ListView.separated(
            shrinkWrap: true,
            itemCount: items.length,
            separatorBuilder: (_, _) => const Divider(color: Colors.black),
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(
                  items[index],
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: MyColor.colorForTextInSell,
                  ),
                ),
                onTap: () {
                  onSelect(items[index]);
                  Navigator.pop(context);
                },
              );
            },
          ),
        );
      },
    );
  }
}
