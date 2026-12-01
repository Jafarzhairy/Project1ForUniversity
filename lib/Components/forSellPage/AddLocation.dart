import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/appTextFieldInSell.dart';
import 'package:ouron/Controller/SellController.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';

class AddLocation extends StatelessWidget {
  const AddLocation({super.key});

  @override
  Widget build(BuildContext context) {
    // جلب الـ SellController
    final SellController sellCtrl = Get.find<SellController>();

    return GetBuilder<SellController>(
      builder: (controller) {
        return GetBuilder<SettingsController1>(
          builder: (controller12) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTextFieldInSell(
                textEditingController: controller.govController,
                title: "1Add".tr, // أو حط الرقم اللي بيترجم للمحافظة
                hint: "3Add".tr,
                isReadOnly: true,
                onTextFieldTap: () {
                  _showSelectionList(context, controller.governorates, (
                    selected,
                  ) {
                    controller.selectGovernorate(selected);
                  });
                },
              ),
              SizedBox(height: 20.h),
              AppTextFieldInSell(
                textEditingController: controller.officeController,
                title: "2Add".tr, // المكتب
                hint: "4Add".tr,
                isReadOnly: true,
                onTextFieldTap: () {
                  if (!controller.isGovernorateSelected) {
                    Get.snackbar(
                      "Warning".tr,
                      "Please select governorate first".tr,
                      backgroundColor: Colors.redAccent,
                      colorText: Colors.white,
                    );
                    return;
                  }
                  List<String> offices = controller.getOfficesForGov(
                    controller.govController.text,
                  );
                  _showSelectionList(context, offices, (selected) {
                    controller.selectOffice(selected);
                  });
                },
              ),
              SizedBox(height: 20.h),
            ],
          ),
        );
      },
    );
  }

  // الدالة السحرية لإظهار القائمة من الأسفل
  void _showSelectionList(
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
            color: MyColor.colorForBellowInCart,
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
                    color: MyColor.colorForBackGroundGialog,
                  ),
                ),
                onTap: () {
                  onSelect(items[index]);
                  Navigator.pop(context); // إغلاق النافذة بعد الاختيار
                },
              );
            },
          ),
        );
      },
    );
  }
}
