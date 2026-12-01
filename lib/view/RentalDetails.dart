import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/button_helper.dart';
import 'package:ouron/Components/textFormField.dart';
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/Controller/RentalDetails_Controller.dart';
import 'package:ouron/Controller/SellerProfileController.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';
import 'package:ouron/view/SellerProfile.dart';

TextEditingController newPriceController = TextEditingController();
GlobalKey<FormState> newPriceFormKey = GlobalKey<FormState>();
ControllerAPI controllerAPI = Get.find<ControllerAPI>();
Sellerprofilecontroller sellerProfileController = Get.put(
  Sellerprofilecontroller(),
);

class Rentaldetails extends StatelessWidget {
  final Map<String, dynamic> productData;
  const Rentaldetails({super.key, required this.productData});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsController1>(
      builder: (controller) => Scaffold(
        backgroundColor: MyColor.mainColor,

        appBar: AppBar(
          iconTheme: IconThemeData(color: MyColor.darkMode, size: 20.sp),
          shadowColor: MyColor.darkMode,
          backgroundColor: MyColor.mainColor,
          title: InkWell(
            onTap: () {
              Get.to(
                () => Sellerprofile(
                  sellerProfile: sellerProfileController.listSellerProfile,
                ),
              );
            },
            child: MyText(
              yourtext: "${productData["owner_name"]}",
              fontFamily: "EBGaramond",
              fontStyle: FontStyle.italic,
              textColor: MyColor.darkMode,
              fontSize: 24.sp,
              fontWeight: FontWeight.normal,
            ),
          ),
        ),
        body: SafeArea(
          child: Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      Container(
                        height: 530.h,
                        width: 390.w,
                        decoration: BoxDecoration(color: Colors.grey),
                        child: Image.network(
                          productData["image"].length > 1
                              ? productData["image"][1]
                              : productData["image"][0],
                          fit: BoxFit.fitHeight,
                        ),
                      ),

                      Positioned(
                        top: 330.h,
                        child: Container(
                          height: 0.h,
                          width: 390.w,
                          decoration: BoxDecoration(
                            color: Colors.black.withAlpha(0),
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 50,
                                spreadRadius: 100,
                                color: Colors.black.withAlpha(100),
                                offset: Offset(0.w, 82.h),
                              ),
                            ],
                          ),
                        ),
                      ),

                      Positioned(
                        top: 372.h,
                        left: 24.w,
                        child: Container(
                          width: 320.w,
                          height: 140.h,
                          child: MyText(
                            yourtext: "${productData['title']}",
                            fontFamily: "EBGaramond",
                            fontStyle: FontStyle.normal,
                            textColor: MyColor.ThirdTextColor,
                            fontSize: 48,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 24.h, left: 24.w, right: 24.w),
                    child: MyText(
                      yourtext: "Curated Excellence",
                      fontFamily: "EBGaramond",
                      fontStyle: FontStyle.italic,
                      textColor: MyColor.ThirdTextColor,
                      fontSize: 30,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 14.h, left: 24.w, right: 24.w),
                    child: MyText(
                      yourtext: "${productData['description']}",
                      fontFamily: "Manrope",
                      fontStyle: FontStyle.normal,
                      textColor: MyColor.secondTextColor,
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      moreInfo(
                        title: "ORIGIN",
                        description: "Syria, ${productData['governorate']}",
                        icon: Icons.access_time_rounded,
                      ),
                      SizedBox(width: 16.w),
                      moreInfo(
                        title: "CONDITION",
                        description: "${productData['condition']}",
                        icon: Icons.check_circle_outlined,
                      ),
                    ],
                  ),

                  Container(
                    margin: EdgeInsets.only(top: 24.h, left: 24.w, right: 24.w),
                    child: MyText(
                      yourtext: "1RentalDetails".tr,
                      fontFamily: "EBGaramond",
                      fontStyle: FontStyle.normal,
                      textColor: MyColor.ThirdTextColor,
                      fontSize: 30,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  Center(
                    child: Container(
                      margin: EdgeInsets.only(
                        top: 14.h,
                        left: 24.w,
                        right: 24.w,
                      ),
                      height: 1.h,
                      width: 340.w,
                      color: MyColor.secondTextColor.withAlpha(150),
                    ),
                  ),
                  Terms(
                    title: "2RentalDetails".tr,
                    description: "3RentalDetails".tr,
                    icon: Icons.shield_outlined,
                  ),

                  Terms(
                    title: "4RentalDetails".tr,
                    description: "5RentalDetails".tr,
                    icon: Icons.build_outlined,
                  ),
                  Terms(
                    title: "6RentalDetails".tr,
                    description: "7RentalDetails".tr,
                    icon: Icons.local_shipping_outlined,
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 24.h, left: 24.w, right: 24.w),
                    width: 342.w,
                    height: 520.h,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: MyColor.darkMode.withAlpha(80),
                        width: 1.w,
                      ),
                      borderRadius: BorderRadius.circular(12.r),
                      color: MyColor.darkMode.withAlpha(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Container(
                          margin: EdgeInsets.only(
                            top: 32.h,
                            left: 32.w,
                            right: 32.w,
                          ),
                          child: MyText(
                            yourtext: "8RentalDetails".tr,
                            fontFamily: "Manrope",
                            fontStyle: FontStyle.normal,
                            textColor: MyColor.secondTextColor,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(
                            top: 8.h,
                            left: 32.w,
                            right: 32.w,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                child: MyText(
                                  yourtext:
                                      "\$${productData['rent_price_daily']}",
                                  fontFamily: "Manrope",
                                  fontStyle: FontStyle.normal,
                                  textColor: MyColor.ThirdTextColor,
                                  fontSize: 48.sp,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                              Container(
                                margin: EdgeInsets.only(
                                  top: 18.h,
                                  left: 8.w,
                                  right: 8.w,
                                ),
                                child: MyText(
                                  yourtext: "/ " + "9RentalDetails".tr,
                                  fontFamily: "Manrope",
                                  fontStyle: FontStyle.normal,
                                  textColor: MyColor.secondTextColor,
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Center(
                          child: Container(
                            margin: EdgeInsets.only(
                              top: 14.h,
                              left: 24.w,
                              right: 24.w,
                            ),
                            height: 1.h,
                            width: 340.w,
                            color: MyColor.secondTextColor.withAlpha(100),
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(
                            top: 32.h,
                            left: 32.w,
                            right: 32.w,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              MyText(
                                yourtext: "10RentalDetails".tr,
                                fontFamily: "MAnrope",
                                fontStyle: FontStyle.normal,
                                textColor: MyColor.secondTextColor,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.normal,
                              ),
                              MyText(
                                yourtext:
                                    "\$${productData['rent_price_daily'] * 10}",
                                fontFamily: "MAnrope",
                                fontStyle: FontStyle.normal,
                                textColor: MyColor.ThirdTextColor,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.normal,
                              ),
                            ],
                          ),
                        ),

                        Container(
                          margin: EdgeInsets.only(
                            top: 32.h,
                            left: 32.w,
                            right: 32.w,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              MyText(
                                yourtext: "11RentalDetails".tr,
                                fontFamily: "MAnrope",
                                fontStyle: FontStyle.normal,
                                textColor: MyColor.secondTextColor,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.normal,
                              ),
                              MyText(
                                yourtext: "12RentalDetails".tr,
                                fontFamily: "MAnrope",
                                fontStyle: FontStyle.normal,
                                textColor: MyColor.ThirdTextColor,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.normal,
                              ),
                            ],
                          ),
                        ),

                        Container(
                          margin: EdgeInsets.only(
                            top: 52.h,
                            left: 32.w,
                            right: 32.w,
                          ),
                          child: buttonHelper(
                            high: 60.h,
                            width: 276.w,
                            color: MyColor.darkMode,
                            text: "13RentalDetails".tr,
                            textsize: 14.sp,
                            BorderColor: MyColor.darkMode,
                            textcolor: MyColor.ThirdTextColor,
                            onPressed: () {
                              final controller = RentalDetailsController();
                              final quantityController = TextEditingController(
                                text: '1',
                              );
                              DateTime? startDate;
                              DateTime? endDate;

                              showDialog(
                                context: context,
                                builder: (dialogContext) {
                                  return StatefulBuilder(
                                    builder: (context, setDialogState) {
                                      return AlertDialog(
                                        backgroundColor: Colors.white,
                                        title: const Text('Add to Cart'),
                                        content: SingleChildScrollView(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              TextField(
                                                controller: quantityController,
                                                keyboardType:
                                                    TextInputType.number,
                                                decoration:
                                                    const InputDecoration(
                                                      labelText: 'Quantity',
                                                      border:
                                                          OutlineInputBorder(),
                                                    ),
                                              ),
                                              const SizedBox(height: 12),
                                              ListTile(
                                                contentPadding: EdgeInsets.zero,
                                                title: const Text('Start Date'),
                                                subtitle: Text(
                                                  startDate == null
                                                      ? 'Select start date'
                                                      : '${startDate!.day.toString().padLeft(2, '0')}/${startDate!.month.toString().padLeft(2, '0')}/${startDate!.year}',
                                                ),
                                                trailing: const Icon(
                                                  Icons.calendar_today,
                                                ),
                                                onTap: () async {
                                                  final picked =
                                                      await showDatePicker(
                                                        context: dialogContext,
                                                        initialDate:
                                                            DateTime.now(),
                                                        firstDate:
                                                            DateTime.now(),
                                                        lastDate: DateTime.now()
                                                            .add(
                                                              const Duration(
                                                                days: 365,
                                                              ),
                                                            ),
                                                      );
                                                  if (picked != null) {
                                                    setDialogState(() {
                                                      startDate = picked;
                                                    });
                                                  }
                                                },
                                              ),
                                              ListTile(
                                                contentPadding: EdgeInsets.zero,
                                                title: const Text('End Date'),
                                                subtitle: Text(
                                                  endDate == null
                                                      ? 'Select end date'
                                                      : '${endDate!.day.toString().padLeft(2, '0')}/${endDate!.month.toString().padLeft(2, '0')}/${endDate!.year}',
                                                ),
                                                trailing: const Icon(
                                                  Icons.calendar_today,
                                                ),
                                                onTap: () async {
                                                  final picked =
                                                      await showDatePicker(
                                                        context: dialogContext,
                                                        initialDate:
                                                            DateTime.now(),
                                                        firstDate:
                                                            DateTime.now(),
                                                        lastDate: DateTime.now()
                                                            .add(
                                                              const Duration(
                                                                days: 365,
                                                              ),
                                                            ),
                                                      );
                                                  if (picked != null) {
                                                    setDialogState(() {
                                                      endDate = picked;
                                                    });
                                                  }
                                                },
                                              ),
                                            ],
                                          ),
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () => Navigator.of(
                                              dialogContext,
                                            ).pop(),
                                            child: const Text('Cancel'),
                                          ),
                                          ElevatedButton(
                                            onPressed: () async {
                                              final quantity = int.tryParse(
                                                quantityController.text.trim(),
                                              );

                                              if (quantity == null ||
                                                  quantity <= 0) {
                                                Get.snackbar(
                                                  'Error',
                                                  'Please enter a valid quantity',
                                                  backgroundColor: Colors.red,
                                                  colorText: Colors.white,
                                                );
                                                return;
                                              }

                                              if (startDate == null ||
                                                  endDate == null) {
                                                Get.snackbar(
                                                  'Error',
                                                  'Please select start and end dates',
                                                  backgroundColor: Colors.red,
                                                  colorText: Colors.white,
                                                );
                                                return;
                                              }

                                              if (endDate!.isBefore(
                                                startDate!,
                                              )) {
                                                Get.snackbar(
                                                  'Error',
                                                  'End date cannot be before start date',
                                                  backgroundColor: Colors.red,
                                                  colorText: Colors.white,
                                                );
                                                return;
                                              }

                                              final productId =
                                                  productData['id'];

                                              // final productType =
                                              //     productData['type'];

                                              final startDateValue =
                                                  '${startDate!.year}/${startDate!.month}/${startDate!.day}';
                                              final endDateValue =
                                                  '${endDate!.year}/${endDate!.month}/${endDate!.day}';

                                              // if (productId == null) {
                                              //   Get.snackbar(
                                              //     'Error',
                                              //     'Invalid product id',
                                              //     backgroundColor: Colors.red,
                                              //     colorText: Colors.white,
                                              //   );
                                              //   return;
                                              // }

                                              Navigator.of(dialogContext).pop();
                                              // print(productId);
                                              // print(productType);
                                              // print(quantity);
                                              await controller.addToCart(
                                                productId,
                                                "rent",
                                                quantity,
                                                startDateValue,
                                                endDateValue,
                                              );
                                            },
                                            child: const Text('Add'),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                },
                              );
                            },
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(
                            top: 20.h,
                            left: 32.w,
                            right: 32.w,
                          ),
                          child: buttonHelper(
                            onPressed: () {
                              Get.dialog(
                                AlertDialog(
                                  title: const Text('Repricing'),
                                  content: Container(
                                    height: 108.h,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        MyText(
                                          yourtext: "ask owner for new price",
                                          fontFamily: "Manrope",
                                          fontStyle: FontStyle.normal,
                                          textColor: MyColor.secondTextColor,
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.normal,
                                        ),
                                        SizedBox(height: 16.h),
                                        textFormField(
                                          hint: 'new price',
                                          controller: newPriceController,
                                          key1: newPriceFormKey,
                                          fontSize: 16,
                                          height: 55,
                                          width: 224,
                                          color: MyColor.secondTextColor,
                                          keyBoardType: TextInputType.number,
                                        ),
                                      ],
                                    ),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Get.back();
                                      },
                                      child: const Text('Cancel'),
                                    ),
                                    ElevatedButton(
                                      onPressed: () async {
                                        Get.back();
                                        final productId = productData['id'];
                                        await controllerAPI.Repricing(
                                          double.parse(
                                            newPriceController.text.trim(),
                                          ),
                                          "rent",
                                          productId,
                                        );
                                        // await controller.repriceItem(productId);
                                      },
                                      child: const Text('Reprice'),
                                    ),
                                  ],
                                ),
                              );
                            },
                            high: 60.h,
                            width: 276.w,
                            color: MyColor.mainColor,
                            text: "Repricing",
                            textsize: 16.sp,
                            BorderColor: MyColor.darkMode.withAlpha(80),
                            textcolor: MyColor.darkMode,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class moreInfo extends StatelessWidget {
  final IconData? icon;
  final String? title;
  final String? description;
  const moreInfo({super.key, this.icon, this.title, this.description});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 32.h, left: 24.w, right: 24.w),
      margin: EdgeInsets.only(top: 32.h),

      height: 163.h,
      width: 160.w,
      decoration: BoxDecoration(
        border: Border.all(color: MyColor.darkMode.withAlpha(80), width: 1.w),
        borderRadius: BorderRadius.circular(12.r),
        color: MyColor.darkMode.withAlpha(20),
      ),
      child: Column(
        spacing: 2.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 30.sp, color: MyColor.darkMode.withAlpha(200)),
          SizedBox(height: 6.h),

          MyText(
            yourtext: "$title",
            fontFamily: 'Manrope',
            fontStyle: FontStyle.normal,
            textColor: MyColor.secondTextColor,
            fontSize: 12.sp,
            fontWeight: FontWeight.normal,
          ),
          MyText(
            yourtext: "$description",
            fontFamily: 'Manrope',
            fontStyle: FontStyle.normal,
            textColor: MyColor.ThirdTextColor,
            fontSize: 12.sp,
            fontWeight: FontWeight.normal,
          ),
        ],
      ),
    );
  }
}

class Terms extends StatelessWidget {
  final IconData? icon;
  final String? title;
  final String? description;
  const Terms({super.key, this.icon, this.title, this.description});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 14.h, left: 24.w, right: 24.w),
      child: Column(
        spacing: 2.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8.h,
            children: [
              Icon(icon, size: 30.sp, color: MyColor.darkMode.withAlpha(200)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2.h,
                children: [
                  MyText(
                    yourtext: "$title",
                    fontFamily: 'Manrope',
                    fontStyle: FontStyle.normal,
                    textColor: MyColor.ThirdTextColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.normal,
                  ),
                  Container(
                    width: 300.w,
                    height: 68.h,
                    child: MyText(
                      yourtext: "$description",
                      fontFamily: 'Manrope',
                      fontStyle: FontStyle.normal,
                      textColor: MyColor.secondTextColor,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
