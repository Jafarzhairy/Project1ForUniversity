import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';

class Listviewfortyoesmusic extends StatefulWidget {
  const Listviewfortyoesmusic({super.key});

  @override
  State<Listviewfortyoesmusic> createState() => _ListviewfortyoesmusicState();
}

List allInstruments = [
{""}



  ]
;

List instruments = [
  "All",
  "Guitar",
  "Piano",
  "Drums",
  "Violin",
  "Saxophone",
  "Flute",
  "Trumpet",
  "Cello",
  "Clarinet",
  "Harp",
];
int selectedIndex = 0;

class _ListviewfortyoesmusicState extends State<Listviewfortyoesmusic> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsController1>(builder: (controller) => 
      Container(
        height: 34.h,
        width: 342.w,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            bool isSelected = selectedIndex == index;
            return Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    child: MyText(
                      yourtext: instruments[index],
                      fontFamily: "Manrope",
                      fontStyle: FontStyle.normal,
                      textColor: isSelected
                          ? Color(0xffD4AF37)
                          : Color(0xff9A9088),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 5.h),
      
                  AnimatedContainer(
                    margin: EdgeInsets.only(
                      left: instruments[index].length * 1.5.w,
                    ),
                    alignment: Alignment.center,
                    duration: const Duration(milliseconds: 300),
                    height: 2.h,
      
                    width: isSelected ? instruments[index].length * 5.w : 0,
                    decoration: BoxDecoration(
                      color: const Color(0xffD4AF37),
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  ),
                ],
              ),
            );
          },
          separatorBuilder: (context, index) {
            return SizedBox(width: 20.w);
          },
          itemCount: instruments.length,
        ),
      ),
    );
  }
}
