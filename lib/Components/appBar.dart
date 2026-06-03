import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';

class MyAppBar extends StatelessWidget {
  const MyAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      iconTheme: IconThemeData(color: MyColor.darkMode),
      flexibleSpace: Container(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: MyColor.bottomBorderForAppBarInDark.withAlpha(180),
              width: 1.w,
            ),
          ),
        ),
        child: AppBar(
          backgroundColor: MyColor.mainColor,
          flexibleSpace: Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: EdgeInsets.only(top: 40.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(width: 50.w),

                      Container(
                        alignment: Alignment.center,

                        child: MyText(
                          yourtext: "Symphony",
                          fontFamily: "EBGaramond",
                          fontStyle: FontStyle.italic,
                          textColor: MyColor.darkMode,
                          fontSize: 30.sp,
                          fontWeight: FontWeight.w100,
                        ),
                      ),
                      SizedBox(width: 100.w),
                      IconButton(
                        padding: EdgeInsets.zero.r, // إزالة المسافة الداخلية

                        onPressed: () {},
                        icon: Icon(
                          Icons.notifications_outlined,
                          size: 30.r,
                          color: MyColor.darkMode,
                        ),
                      ),

                      SizedBox(
                        width: 36.w,
                        height: 38.h,

                        child: ClipRRect(
                          borderRadius: BorderRadius.all(Radius.circular(40.r)),
                          child: Image.asset("images/unnamed (2).jpg"),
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
    );
  }
}
