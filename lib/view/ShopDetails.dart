import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/button_helper.dart';
import 'package:ouron/Controller/DisplayVideoController.dart';
import 'package:ouron/Controller/RentalDetails_Controller.dart';
import 'package:ouron/Controller/SellerProfileController.dart';
import 'package:ouron/Controller/VideoController.dart';
import 'package:ouron/view/DisplayVideoWidget.dart';
import 'package:ouron/view/SellerProfile.dart';
import 'package:video_player/video_player.dart';

Sellerprofilecontroller sellerProfileController = Get.put(
  Sellerprofilecontroller(),
);

class Shopdetails extends StatelessWidget {
  final int productId;
  final String title;
  final String nameOfOwner;
  final double price;
  final String description;
  final String video;
  final String image;
  final int idSeller;

  const Shopdetails({
    super.key,
    required this.productId,
    required this.title,
    required this.nameOfOwner,
    required this.price,
    required this.description,
    required this.video,
    required this.image,
    required this.idSeller,
  });

  @override
  Widget build(BuildContext context) {
    // VideoController controller = Get.put(VideoController());
    return SafeArea(
      child: Scaffold(
        bottomNavigationBar: NavigationBarTheme(
          data: NavigationBarThemeData(
            elevation: 100,
            height: 103.h,
            shadowColor: MyColor.secondTextColor,
          ),
          child: Container(
            margin: EdgeInsets.only(
              left: 23.w,
              right: 23.w,
              top: 16.h,
              bottom: 8.h,
            ),
            child: Row(
              children: [
                buttonHelper(
                  high: 54.h,
                  width: 164.w,
                  color: MyColor.mainColor,
                  text: "NEGOTIATION",
                  textsize: 14.sp,
                  BorderColor: MyColor.darkMode.withAlpha(100),
                  textcolor: MyColor.darkMode,
                ),
                SizedBox(width: 16.w),
                buttonHelper(
                  onPressed: () {
                    DateTime? startDate;
                    DateTime? endDate;
                    final controller = RentalDetailsController();
                    final quantityController = TextEditingController(text: '1');
                    showDialog(
                      context: context,
                      builder: (dialogContext) {
                        return StatefulBuilder(
                          builder: (context, setDialogState) {
                            return AlertDialog(
                              backgroundColor: MyColor.darkMode,
                              title: const Text('Add to Cart'),
                              content: SingleChildScrollView(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    TextField(
                                      controller: quantityController,
                                      keyboardType: TextInputType.number,
                                      decoration: const InputDecoration(
                                        labelText: 'Quantity',
                                        border: OutlineInputBorder(),
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                  ],
                                ),
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Navigator.of(dialogContext).pop(),
                                  child: const Text('Cancel'),
                                ),
                                ElevatedButton(
                                  onPressed: () async {
                                    final quantity = int.tryParse(
                                      quantityController.text.trim(),
                                    );

                                    if (quantity == null || quantity <= 0) {
                                      Get.snackbar(
                                        'Error',
                                        'Please enter a valid quantity',
                                        backgroundColor: Colors.red,
                                        colorText: Colors.white,
                                      );
                                      return;
                                    }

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
                                      "sale",
                                      quantity,
                                      "0/0/0",
                                      "0/0/0",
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
                  high: 54.h,
                  width: 164.w,
                  color: MyColor.darkMode,
                  text: "ADD TO CART",
                  textsize: 14.sp,
                  BorderColor: MyColor.darkMode,
                  textcolor: MyColor.mainColor,
                ),
              ],
            ),
          ),
        ),
        backgroundColor: MyColor.mainColor,

        appBar: AppBar(
          iconTheme: IconThemeData(color: MyColor.darkMode, size: 20.sp),
          shadowColor: MyColor.darkMode,
          backgroundColor: MyColor.mainColor,
          title: MyText(
            yourtext: "Synphony",
            fontFamily: "EBGaramond",
            fontStyle: FontStyle.italic,
            textColor: MyColor.darkMode,
            fontSize: 24.sp,
            fontWeight: FontWeight.normal,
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
                        child: Image.network(image, fit: BoxFit.cover),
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
                        top: 332.h,
                        left: 24.w,
                        child: Row(
                          children: [
                            Icon(Icons.star, color: MyColor.darkMode),
                            SizedBox(width: 8.w),
                            MyText(
                              yourtext: "4.5",
                              fontFamily: "Manrope",
                              fontStyle: FontStyle.normal,
                              textColor: MyColor.darkMode,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        top: 372.h,
                        left: 24.w,
                        child: Container(
                          width: 320.w,
                          height: 140.h,
                          child: MyText(
                            yourtext: title,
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
                  SizedBox(height: 32.h),
                  Row(
                    children: [
                      Container(
                        margin: EdgeInsets.only(left: 24.w),

                        child: MyText(
                          yourtext: "Owner : ",
                          fontFamily: "Manrope",
                          fontStyle: FontStyle.normal,
                          textColor: MyColor.darkMode,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 4.w),
                      InkWell(
                        onTap: () {
                          // print(idSeller);
                          // sellerProfileController.getSellerProfile(idSeller);
                          // print(
                          //   "Seller profile data: ${sellerProfileController.listSellerProfile}",
                          // );
                          Get.to(
                            Sellerprofile(
                              sellerProfile:
                                  sellerProfileController.listSellerProfile,
                            ),
                          );
                        },
                        child: Container(
                          child: MyText(
                            yourtext: nameOfOwner,
                            fontFamily: "Manrope",
                            fontStyle: FontStyle.normal,
                            textColor: MyColor.darkMode,
                            fontSize: 20.sp,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 40.h),
                  Container(
                    margin: EdgeInsets.only(left: 24.w),

                    child: MyText(
                      yourtext: "INVESTMENT VALUE",
                      fontFamily: "Mnrope",
                      fontStyle: FontStyle.normal,
                      textColor: MyColor.secondTextColor,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Container(
                    margin: EdgeInsets.only(left: 24.w),

                    child: MyText(
                      yourtext: "\$ $price",
                      fontFamily: "Mnrope",
                      fontStyle: FontStyle.normal,
                      textColor: MyColor.ThirdTextColor,
                      fontSize: 36.sp,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  SizedBox(height: 84.h),
                  Container(
                    margin: EdgeInsets.only(left: 24.w),

                    child: MyText(
                      yourtext: "Description",
                      fontFamily: "EBGaramond",
                      fontStyle: FontStyle.normal,
                      textColor: MyColor.ThirdTextColor,
                      fontSize: 30.sp,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(left: 24.w, top: 16.h),
                    child: Row(
                      children: [
                        Container(
                          width: 0.5.w,
                          height: 309.h,
                          color: MyColor.darkMode,
                        ),
                        Container(
                          width: 293.w,
                          height: 309.h,
                          margin: EdgeInsets.only(left: 24.w, right: 24.w),
                          child: MyText(
                            yourtext: description,
                            fontFamily: "Manrope",
                            fontStyle: FontStyle.normal,
                            textColor: MyColor.secondTextColor,
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w200,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 48.h),
                  Align(
                    alignment: Alignment.center,
                    child: DisplayVideoWidget(videoUrl: video),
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
