import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';

class Cardforfavorite extends StatefulWidget {
  final String imagepath;
  final String nameINstrument;
  final double price;
  final int index;
  const Cardforfavorite({
    super.key,
    required this.imagepath,
    required this.nameINstrument,
    required this.price,
    required this.index,
  });

  @override
  State<Cardforfavorite> createState() => _CardforfavoriteState();
}

class _CardforfavoriteState extends State<Cardforfavorite> {
  ControllerAPI controllerAPI = Get.find<ControllerAPI>();
  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsController1>(builder: (controller) => 
     Container(
        decoration: BoxDecoration(
          color: MyColor.colorForCardBackGroundInFavorite,
          borderRadius: BorderRadius.all(Radius.circular(12.r)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 255.h,
                  width: 340.w,
                  child: ClipRRect(
                    borderRadius: BorderRadius.all(Radius.circular(12.r)),
                    child: Image.network(widget.imagepath, fit: BoxFit.cover),
                  ),
                ),
      
                GetBuilder<ControllerAPI>(
                  builder: (controller) => InkWell(
                    onTap: () async {
                      print(widget.index);
                      await controller.favoriteProduct(widget.index);
                      // await controller.getFavourits();
                      // await controller.apiForShop();
                    },
                    child: Container(
                      margin: EdgeInsets.only(left: 295.w, top: 10.h),
                      alignment: Alignment.center,
                      height: 36.h,
                      width: 35.w,
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 4,
                            color: MyColor.colorForBackGrounIconInFavorite,
                          ),
                        ],
                        color: MyColor.colorForBackGrounIconInFavorite,
                        borderRadius: BorderRadius.all(Radius.circular(36.r)),
                      ),
                      child: Icon(Icons.favorite, color: Colors.red, size: 24.sp),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  margin: EdgeInsets.only(left: 12.w),
                  child: MyText(
                    yourtext: widget.nameINstrument,
                    fontFamily: "EB Garamond",
                    fontStyle: FontStyle.normal,
                    textColor: MyColor.colorForNameInstrumentInFavorite,
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 5.h),
                Container(
                  margin: EdgeInsets.only(right: 12.w),
                  child: MyText(
                    yourtext: "\$${widget.price.toStringAsFixed(2)}",
                    fontFamily: "Manrope",
                    fontStyle: FontStyle.normal,
                    textColor: MyColor.colorForPriceInFavorite,
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            SizedBox(height: 15.h),
          ],
        ),
      ),
    );
  }
}
