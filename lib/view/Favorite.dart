import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:ouron/Components/CardForFavorite.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Controller/ControllerAPI.dart';

class Favorite extends StatefulWidget {
  const Favorite({super.key});

  @override
  State<Favorite> createState() => _FavoriteState();
}

class _FavoriteState extends State<Favorite> {
  ControllerAPI controllerAPI = Get.find<ControllerAPI>();
  @override
  initState() {
    fetchfavorites();
    super.initState();
  }

  void fetchfavorites() async {
    await controllerAPI.apiForShop();
    await controllerAPI.getFavourits(); // ضفنا await هون ليتأكد إنه جاب الداتا
    // شلنا الـ setState لأنو الـ update() جوا الكونترولر رح تتكفل بكل شي
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 24.w, top: 20.h, right: 25.w, bottom: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyText(
            yourtext: "Your Favorites",
            fontFamily: "EB Garamond",
            fontStyle: FontStyle.normal,
            textColor: MyColor.colorForTitleInFavoriteInDark,
            fontSize: 32.sp,
            fontWeight: FontWeight.w400,
          ),

          SizedBox(
            height: 72.h,
            width: 342.w,
            child: MyText(
              yourtext:
                  "A curated collection of your most covetedinstruments, awaiting their moment in yourmasterpiece.",
              fontFamily: "Manrope",
              fontStyle: FontStyle.normal,
              textColor: MyColor.colorForSubTitleInFavoriteInDark,
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 24),
          GetBuilder<ControllerAPI>(
            builder: (controller) => Expanded(
              child: (controllerAPI.favoritsList.isEmpty)
                  ? Container(
                      height: 200.h,
                      width: 342.w,
                      alignment: Alignment.center,
                      child: MyText(
                        yourtext: "Your favorites list is empty.",
                        fontFamily: "Manrope",
                        fontStyle: FontStyle.normal,
                        textColor: MyColor.colorForSubTitleInFavoriteInDark,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    )
                  : ListView.separated(
                      itemBuilder: (context, index) {
                        return Cardforfavorite(
                          imagepath: controller.favoritsList[index]['image'],
                          nameINstrument: "jsadhasd",
                          index: controller.favoritsList[index]['id'],
                          price: double.parse(
                            controller.favoritsList[index]['price'].toString(),
                          ),
                        );
                      },
                      separatorBuilder: (context, index) =>
                          SizedBox(height: 24.h),
                      itemCount: controller.favoritsList.length,
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
