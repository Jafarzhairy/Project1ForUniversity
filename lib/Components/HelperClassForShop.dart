import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Controller/AudioController.dart';

class Helperclassforshop extends StatefulWidget {
  final List<Image> listOfImage;
  final String name;
  final double price;
  final String audioPath;

  Helperclassforshop({
    super.key,
    required this.listOfImage,
    required this.name,
    required this.price,
    required this.audioPath,
  });

  @override
  State<Helperclassforshop> createState() => _HelperclassforshopState();
}

class _HelperclassforshopState extends State<Helperclassforshop> {
  int currentImage = 0;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: NeverScrollableScrollPhysics(),
      child: Container(
        height: 438.h,
        width: 342.w,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 366.h,
                  width: 342.w,
                  child: PageView.builder(
                    onPageChanged: (value) {
                      setState(() {
                        currentImage = value;
                      });
                      print(value);
                    },
                    itemCount: widget.listOfImage.length,
                    itemBuilder: (context, index) => ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      child: widget.listOfImage[index],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 10.h,
                  right: 10.w, // حطيناها بالزاوية العلوية اليمين
                  child: GetBuilder<AudioController>(
                    builder: (controller) {
                      bool isPlaying = controller.audioPath == widget.audioPath;
                      return GestureDetector(
                        onTap: () => controller.toggleAudio(widget.audioPath),
                        child: Container(
                          padding: EdgeInsets.all(8.w),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(
                              0.5,
                            ), // خلفية شفافة لتبين
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            isPlaying
                                ? Icons.volume_up
                                : Icons.volume_off, // الأيقونة بتتغير
                            color: Colors.white,
                            size: 24.sp,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyText(
                  yourtext: widget.name,
                  fontFamily: "EBGaramond",
                  fontStyle: FontStyle.normal,
                  textColor: MyColor.ColorForTextInShopInDark,
                  fontSize: 20.sp,
                  fontWeight: FontWeight(1),
                ),
                MyText(
                  yourtext: "\$${widget.price.toStringAsFixed(2)}",
                  fontFamily: "EBGaramond",
                  fontStyle: FontStyle.normal,
                  textColor: Color(0xffD4AF37),
                  fontSize: 20.sp,
                  fontWeight: FontWeight(1),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                widget.listOfImage.length,
                (index) => AnimatedContainer(
                  height: 8.h,
                  width: 8.w,
                  margin: EdgeInsets.symmetric(horizontal: 4.w),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: currentImage == index
                        ? MyColor.ColorForTextInShopInDark
                        : MyColor.ColorForTextInShopInDark.withOpacity(0.5),
                  ),
                  duration: Duration(milliseconds: 300),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
