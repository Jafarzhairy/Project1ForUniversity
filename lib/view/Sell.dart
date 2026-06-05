import 'dart:ui';
import 'dart:ui' as BorderType;

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';

import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyInfoInSellPage.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/RadioList.dart';
import 'package:ouron/Components/appTextFieldInSell.dart';
import 'package:ouron/Components/button_helper.dart';
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/Controller/ControllerimagePicker.dart';
import 'package:ouron/Components/textFormField.dart';
import 'package:ouron/Controller/AudioController.dart';
import 'package:ouron/Controller/VideoController.dart';
import 'package:video_player/video_player.dart';

class Sell extends StatefulWidget {
  const Sell({super.key});

  @override
  State<Sell> createState() => _SellState();
}

int myState = 0;
int stateInstrument = 0;
int stateOrder = 0;
int statePricer = 0;

List<String> instrumentTypes = [
  "Piano",
  "Guitar",
  "Violin",
  "Drum Set",
  "Saxophone",
  "Flute",
  "Bass Guitar",
  "Cello",
  "Trumpet",
  "Keyboard / Synthesizer",
]; // أمثلة
List sellOrder = [
  {
    "icon": Icon(Icons.request_page, color: Color(0xffD4AF37)),
    "description": "Total Price",
    "number": "1000",
  },
  {
    "icon": Icon(Icons.receipt_long_outlined, color: Color(0xffD4AF37)),
    "description": "Rent Requests",
    "number": "12",
  },
  {
    "icon": Icon(Icons.store_mall_directory_rounded, color: Color(0xffD4AF37)),
    "description": "Sell Requests",
    "number": "1000",
  },
];
String dateOFStarting = "12/12/2020";
final GlobalKey scrollKey = GlobalKey();
final TextEditingController textEditingControllerForTitle =
    TextEditingController();
final GlobalKey<FormState> keyForDescription = GlobalKey();
final TextEditingController textEditingControllerForDescription =
    TextEditingController();
final GlobalKey<FormState> keyForSell = GlobalKey();
final TextEditingController textEditingControllerForSell =
    TextEditingController();
final GlobalKey<FormState> keyForRent = GlobalKey();
final TextEditingController textEditingControllerForRent =
    TextEditingController();
final GlobalKey<FormState> numberOfInstrumentKey = GlobalKey();
final TextEditingController textEditingControllerForNumberOfInst =
    TextEditingController();

final ControllerimagePicker imageController = Get.put(ControllerimagePicker());
final AudioController audioController = Get.put(AudioController());
final VideoController videoCtrl = Get.put(VideoController());
final ControllerAPI controllerAPI = Get.find();

int instrumentType1 = 0;
int instrumentType2 = 0;
String instrumentCondition = "";
int announcement = -1;
int repricing = -1;

class _SellState extends State<Sell> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        color: MyColor.colorForBackGroundSellInDark,
        child: Container(
          margin: EdgeInsets.only(top: 32.h, left: 24.w, right: 24.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(12.r)),
                      ),
                      height: 120.h,
                      width: 89.w,
                      child: ClipRRect(
                        borderRadius: BorderRadius.all(Radius.circular(12.r)),
                        child: Image.asset(
                          "images/images (1).jpg",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Container(
                      height: 120.h,
                      width: 170.w,
                      margin: EdgeInsets.only(left: 24.w, right: 24.w),
                      child: Column(
                        // mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MyText(
                            yourtext: "Seller Level",
                            fontFamily: "Manrope",
                            fontStyle: FontStyle.normal,
                            textColor: Color(0xffD4AF37),
                            fontSize: 14.sp,
                            fontWeight: FontWeight(1),
                          ),

                          MyText(
                            yourtext: """Premium Seller""",
                            fontFamily: "Manrope",
                            fontStyle: FontStyle.normal,
                            textColor: MyColor.colorForTextInSellInDark,
                            fontSize: 24.sp,
                            fontWeight: FontWeight.bold,
                          ),
                          MyText(
                            yourtext: """Member From $dateOFStarting """,
                            fontFamily: "Manrope",
                            fontStyle: FontStyle.normal,
                            textColor: Color(0xff605850),
                            fontSize: 14.sp,
                            fontWeight: FontWeight(1),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                InkWell(
                  onTap: () {
                    if (scrollKey.currentContext != null) {
                      Scrollable.ensureVisible(
                        scrollKey.currentContext!,
                        duration: Duration(milliseconds: 800), // سرعة النزول
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                  child: buttonHelper(
                    high: 56.h,
                    width: 340.w,
                    color: Color(0xffD4AF37),
                    text: "Add New Instrument",
                    textsize: 16.sp,
                    BorderColor: Color(0xffD4AF37),
                    textcolor: MyColor.colorForTextInSellInDark,
                  ),
                ),
                SizedBox(height: 30.h),
                Container(
                  height: 450.h,
                  width: 342.w,
                  child: ListView.separated(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: false,
                    separatorBuilder: (context, index) =>
                        Container(height: 20.h),
                    itemCount: sellOrder.length,
                    itemBuilder: (context, index) {
                      return Myinfoinsellpage(
                        index: index,
                        icon: sellOrder[index]["icon"],
                        description: sellOrder[index]["description"],
                        number: sellOrder[index]["number"],
                      );
                    },
                  ),
                ),

                SizedBox(height: 20.h),

                Container(
                  key: scrollKey,
                  width: 342.w,
                  height: 1800.h,
                  decoration: BoxDecoration(
                    color: MyColor.colorForCardInSellInDark,
                    borderRadius: BorderRadius.all(Radius.circular(12.r)),
                  ),
                  child: Center(
                    child: Container(
                      margin: EdgeInsets.only(
                        top: 32.h,
                        left: 32.w,
                        right: 32.w,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          MyText(
                            yourtext: "List New Instrument",
                            fontFamily: "Manrope",
                            fontStyle: FontStyle.normal,
                            textColor: MyColor.colorForTextInSellInDark,
                            fontSize: 24.sp,
                            fontWeight: FontWeight.w800,
                          ),
                          SizedBox(height: 24.h),
                          Container(
                            margin: EdgeInsets.only(right: 32.w),
                            child: AppTextFieldInSell(
                              textEditingController:
                                  textEditingControllerForTitle,
                              title: "Instrument Type",

                              hint: "Chose Your Instrument Type",
                              isReadOnly: true,
                              onTextFieldTap: () {
                                showModalBottomSheet(
                                  context: context,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(20.r),
                                    ),
                                  ),
                                  builder: (context) {
                                    return Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.vertical(
                                          top: Radius.circular(20.r),
                                        ),
                                        ////================================ تارك ل جرب وضع ال light and night ===================================================================================
                                        color: Color.fromARGB(255, 50, 45, 45),
                                      ),

                                      padding: EdgeInsets.all(16.r),
                                      child: ListView.separated(
                                        shrinkWrap: true,
                                        itemCount: instrumentTypes.length,
                                        separatorBuilder: (context, index) =>
                                            Divider(color: Color(0xff000000)),
                                        itemBuilder: (context, index) {
                                          return ListTile(
                                            title: Text(
                                              instrumentTypes[index],
                                              style: TextStyle(
                                                fontSize: 16.sp,
                                                color: MyColor
                                                    .colorForTextInSellInDark,
                                              ),
                                            ),
                                            onTap: () {
                                              textEditingControllerForTitle
                                                      .text =
                                                  instrumentTypes[index];

                                              Navigator.pop(context);
                                            },
                                          );
                                        },
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                          ),
                          MyText(
                            yourtext: "Description",
                            fontFamily: "Manrope",
                            fontStyle: FontStyle.normal,
                            textColor: MyColor
                                .colorForTextListAddNewInstrumentInSellInDark,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w800,
                          ),
                          SizedBox(height: 8.h),

                          textFormField(
                            hint: """Describe the condition, history
                        , and tone...""",
                            controller: textEditingControllerForDescription,
                            key1: keyForDescription,
                            fontSize: 16.sp,
                            height: 100.h,
                            width: 280.w,
                            color: Colors.white.withOpacity(0.5),
                          ),

                          SizedBox(height: 24.h),

                          Row(
                            children: [
                              MyText(
                                yourtext: "I will but it for:",
                                fontFamily: "Manrope",
                                fontStyle: FontStyle.normal,
                                textColor: MyColor
                                    .colorForTextListAddNewInstrumentInSellInDark,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w800,
                              ),
                              SizedBox(width: 2.w),
                              Radiolist(
                                number: 1,
                                groupValue: myState,
                                onChanged: (int? value) {
                                  setState(() {
                                    myState = 1;
                                    instrumentType1 = 1;
                                    instrumentType2 = 0;
                                  });
                                },
                              ),
                              SizedBox(width: 5.w),
                              MyText(
                                yourtext: "Rentting",
                                fontFamily: "Manrope",
                                fontStyle: FontStyle.normal,
                                textColor: MyColor
                                    .colorForTextListAddNewInstrumentInSellInDark,
                                fontSize: 14.sp,
                                fontWeight: FontWeight(1),
                              ),
                              SizedBox(width: 10.w),
                              Radiolist(
                                number: 2,
                                groupValue: myState,
                                onChanged: (int? value) {
                                  setState(() {
                                    myState = 2;
                                    instrumentType1 = 0;
                                    instrumentType2 = 1;
                                  });
                                },
                              ),

                              SizedBox(width: 5.w),
                              MyText(
                                yourtext: "Selling",
                                fontFamily: "Manrope",
                                fontStyle: FontStyle.normal,
                                textColor: MyColor
                                    .colorForTextListAddNewInstrumentInSellInDark,
                                fontSize: 14.sp,
                                fontWeight: FontWeight(1),
                              ),
                            ],
                          ),
                          SizedBox(height: 10.h),

                          Row(
                            children: [
                              MyText(
                                yourtext: "State Instrument :",
                                fontFamily: "Manrope",
                                fontStyle: FontStyle.normal,
                                textColor: MyColor
                                    .colorForTextListAddNewInstrumentInSellInDark,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w800,
                              ),

                              Radiolist(
                                number: 1,
                                groupValue: stateInstrument,
                                onChanged: (int? value) {
                                  setState(() {
                                    stateInstrument = 1;
                                    instrumentCondition = "new";
                                  });
                                },
                              ),

                              SizedBox(width: 5.w),
                              MyText(
                                yourtext: "New",
                                fontFamily: "Manrope",
                                fontStyle: FontStyle.normal,
                                textColor: MyColor
                                    .colorForTextListAddNewInstrumentInSellInDark,
                                fontSize: 14.sp,
                                fontWeight: FontWeight(1),
                              ),
                              SizedBox(width: 20.w),
                              Radiolist(
                                number: 2,
                                groupValue: stateInstrument,
                                onChanged: (int? value) {
                                  setState(() {
                                    stateInstrument = 2;
                                    instrumentCondition = "used";
                                  });
                                },
                              ),

                              SizedBox(width: 5.w),
                              MyText(
                                yourtext: "Used",
                                fontFamily: "Manrope",
                                fontStyle: FontStyle.normal,
                                textColor: MyColor
                                    .colorForTextListAddNewInstrumentInSellInDark,
                                fontSize: 14.sp,
                                fontWeight: FontWeight(1),
                              ),
                            ],
                          ),
                          (myState == 1)
                              ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 20.h),
                                    MyText(
                                      yourtext: "Rent / Day (\$)",
                                      fontFamily: "Manrope",
                                      fontStyle: FontStyle.normal,
                                      textColor: MyColor
                                          .colorForTextListAddNewInstrumentInSellInDark,
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w800,
                                    ),
                                    SizedBox(height: 8.h),

                                    textFormField(
                                      hint: "Rent day",
                                      controller: textEditingControllerForRent,
                                      key1: keyForRent,
                                      fontSize: 16.sp,
                                      height: 60.h,
                                      width: 130.w,
                                      color: Colors.white.withOpacity(0.5),
                                    ),
                                  ],
                                )
                              : Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 20.h),
                                    MyText(
                                      yourtext: "Selling Price (\$)",
                                      fontFamily: "Manrope",
                                      fontStyle: FontStyle.normal,
                                      textColor: MyColor
                                          .colorForTextListAddNewInstrumentInSellInDark,
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w800,
                                    ),
                                    SizedBox(height: 8.h),

                                    textFormField(
                                      hint: "Sell price",
                                      controller: textEditingControllerForSell,
                                      key1: keyForSell,
                                      fontSize: 16.sp,
                                      height: 60.h,
                                      width: 130.w,
                                      color: Colors.white.withOpacity(0.5),
                                    ),
                                  ],
                                ),
                          SizedBox(height: 20.h),
                          MyText(
                            yourtext:
                                "How many instruments you have From this type ",
                            fontFamily: "Manrope",
                            fontStyle: FontStyle.normal,
                            textColor: MyColor
                                .colorForTextListAddNewInstrumentInSellInDark,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w800,
                          ),
                          SizedBox(height: 10.h),
                          textFormField(
                            hint: 'Input Number',
                            controller: textEditingControllerForNumberOfInst,
                            key1: numberOfInstrumentKey,
                            fontSize: 16.sp,
                            height: 60.h,
                            width: 280.w,
                            color: Colors.white.withOpacity(0.5),
                            keyBoardType: TextInputType.number,
                          ),

                          SizedBox(height: 20.h),
                          MyText(
                            yourtext: "Instrunents Photos (Up to 3)",
                            fontFamily: "Manrope",
                            fontStyle: FontStyle.normal,
                            textColor: MyColor
                                .colorForTextListAddNewInstrumentInSellInDark,
                            fontSize: 15.sp,
                            fontWeight: FontWeight(1),
                          ),
                          SizedBox(height: 15.h),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // 1. زر إضافة الصور
                              InkWell(
                                onTap: () {
                                  imageController
                                      .showImagePickerOptions(); // 👈 استدعاء الدالة من الكلاس المعزول
                                },
                                child: DottedBorder(
                                  options: RoundedRectDottedBorderOptions(
                                    color: Color(0xffD4AF37),
                                    strokeWidth: 2.0,
                                    dashPattern: [8.0, 4.0],
                                    radius: Radius.circular(12.r),
                                  ),
                                  child: Container(
                                    height: 160.h, // أو بالـ .h
                                    width: 275.w, // أو بالـ .w
                                    child: Center(
                                      child: Icon(
                                        Icons.add_a_photo,
                                        color: Color(0xffD4AF37),
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              SizedBox(height: 16.h),

                              Obx(() {
                                if (imageController.selectedImages.isEmpty) {
                                  return SizedBox.shrink();
                                }

                                return Wrap(
                                  spacing: 10,
                                  runSpacing: 10,
                                  children: List.generate(
                                    imageController.selectedImages.length,
                                    (index) {
                                      return Stack(
                                        children: [
                                          // الصورة
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            child: Image.file(
                                              imageController
                                                  .selectedImages[index],
                                              height: 80,
                                              width: 80,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          // زر الحذف الصغير فوق الصورة (عشان يقدر يغير رأيه)
                                          Positioned(
                                            top: -5,
                                            right: -5,
                                            child: IconButton(
                                              icon: Icon(
                                                Icons.cancel,
                                                color: Colors.red,
                                              ),
                                              onPressed: () {
                                                imageController.removeImage(
                                                  index,
                                                );
                                              },
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                );
                              }),
                            ],
                          ),
                          MyText(
                            yourtext:
                                "Instrunent's Audio (Not More Than 30 Seconds)",
                            fontFamily: "Manrope",
                            fontStyle: FontStyle.normal,
                            textColor: MyColor
                                .colorForTextListAddNewInstrumentInSellInDark,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w800,
                          ),
                          SizedBox(height: 15.h),

                          SizedBox(
                            width: 300.w,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                InkWell(
                                  onTap: () {
                                    audioController.pickAudioForUpload();
                                  },

                                  child: buttonHelper(
                                    high: 50.h,
                                    width: 280.w,
                                    color: Color(0xffD4AF37),
                                    text: "Add Audio",
                                    textsize: 16.sp,
                                    BorderColor: Color(0xffD4AF37),
                                    textcolor: Colors.white,
                                  ),
                                ),

                                GetBuilder<AudioController>(
                                  builder: (audioCtrl) {
                                    if (audioCtrl.selectedAudioFile == null) {
                                      return SizedBox.shrink();
                                    }

                                    String fileName = audioCtrl
                                        .selectedAudioFile!
                                        .path
                                        .split('/')
                                        .last;
                                    String filePath =
                                        audioCtrl.selectedAudioFile!.path;

                                    bool isPlaying =
                                        audioCtrl.audioPath == filePath;

                                    return Padding(
                                      padding: EdgeInsets.only(top: 16.h),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              IconButton(
                                                icon: Icon(
                                                  isPlaying
                                                      ? Icons
                                                            .pause_circle_filled
                                                      : Icons
                                                            .play_circle_filled,
                                                  color: Color(0xffD4AF37),
                                                  size: 30.sp,
                                                ),
                                                onPressed: () {
                                                  audioCtrl.toggleAudio(
                                                    filePath,
                                                  );
                                                },
                                              ),
                                              SizedBox(width: 8.w),
                                              Text(
                                                fileName,
                                                style: TextStyle(
                                                  color: MyColor
                                                      .colorForTextInSellInDark,
                                                  fontSize: 14.sp,
                                                ),
                                              ),
                                            ],
                                          ),
                                          IconButton(
                                            icon: Icon(
                                              Icons.cancel,
                                              color: Colors.red,
                                            ),
                                            onPressed: () {
                                              audioCtrl.removePickedAudio();
                                            },
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                                SizedBox(height: 10.h),

                                MyText(
                                  yourtext:
                                      "Instrunent's video (Not More Than 30 Seconds)",
                                  fontFamily: "Manrope",
                                  fontStyle: FontStyle.normal,
                                  textColor: MyColor
                                      .colorForTextListAddNewInstrumentInSellInDark,
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w800,
                                ),

                                SizedBox(height: 15.h),
                                Obx(() {
                                  // إذا ما في فيديو، بنعرض الزر تبعك
                                  if (imageController.selectedVideo.value ==
                                      null) {
                                    return InkWell(
                                      onTap: () async {
                                        imageController
                                            .showVideoPickerOptions();
                                      },
                                      child: buttonHelper(
                                        high: 50.h,
                                        width: 280.w,
                                        color: const Color(0xffD4AF37),
                                        text: "Add Video",
                                        textsize: 16.sp,
                                        BorderColor: const Color(0xffD4AF37),
                                        textcolor: Colors.white,
                                      ),
                                    );
                                  } else {
                                    // ----------------------------------------------------
                                    // إذا تم اختيار فيديو، بنعرض مشغل الفيديو واسم الملف
                                    // ----------------------------------------------------

                                    // 🌟 هون التعديل الجوهري: رح نستنى النتيجة من دالة التهيئة
                                    if (!videoCtrl.isInitialized.value &&
                                        videoCtrl.videoPlayerController ==
                                            null) {
                                      videoCtrl
                                          .initializeVideo(
                                            imageController
                                                .selectedVideo
                                                .value!,
                                          )
                                          .then((isSuccess) {
                                            // إذا الفيديو انرفض (لأنه أطول من 30 ثانية)
                                            if (isSuccess == false) {
                                              // بنمسح الفيديو من الذاكرة لحتى نرجع زر "Add Video" ونطفي دائرة التحميل
                                              Future.delayed(Duration.zero, () {
                                                imageController
                                                        .selectedVideo
                                                        .value =
                                                    null;
                                              });
                                            }
                                          });
                                    }

                                    // ⚠️ عشان ما يضرب إيرور أثناء المسح، لازم نتأكد إنو selectedVideo مو null قبل ما نجيب اسمه
                                    if (imageController.selectedVideo.value ==
                                        null) {
                                      return const SizedBox(); // بنرجع ويدجت فاضي مؤقتاً لحتى يبني الواجهة من جديد
                                    }

                                    String fileName = imageController
                                        .selectedVideo
                                        .value!
                                        .path
                                        .split('/')
                                        .last;

                                    return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        // 1. مربع عرض الفيديو
                                        Obx(() {
                                          if (!videoCtrl.isInitialized.value) {
                                            return const Padding(
                                              padding: EdgeInsets.all(20.0),
                                              child: CircularProgressIndicator(
                                                color: Color(0xffD4AF37),
                                              ), // دائرة تحميل بين ما يجهز
                                            );
                                          }
                                          return Container(
                                            width: 280.w,
                                            height: 280.h,
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: const Color(0xffD4AF37),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            clipBehavior: Clip.hardEdge,
                                            child: ClipRRect(
                                              borderRadius: BorderRadius.all(
                                                Radius.circular(12.r),
                                              ),
                                              child: AspectRatio(
                                                aspectRatio: videoCtrl
                                                    .videoPlayerController!
                                                    .value
                                                    .aspectRatio,
                                                child: Stack(
                                                  alignment: Alignment.center,
                                                  children: [
                                                    // مشغل الفيديو الفعلي
                                                    VideoPlayer(
                                                      videoCtrl
                                                          .videoPlayerController!,
                                                    ),

                                                    // أيقونة التشغيل والإيقاف الشفافة فوق الفيديو
                                                    IconButton(
                                                      icon: Icon(
                                                        videoCtrl
                                                                .isPlaying
                                                                .value
                                                            ? Icons
                                                                  .pause_circle_filled
                                                            : Icons
                                                                  .play_circle_filled,
                                                        color: Colors.white
                                                            .withOpacity(0.8),
                                                        size: 50.sp,
                                                      ),
                                                      onPressed: () {
                                                        videoCtrl.toggleVideo();
                                                      },
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          );
                                        }),

                                        SizedBox(height: 10.h),

                                        // 2. شريط معلومات الملف (الاسم وزر الحذف) متل تصميم الصوت
                                        Container(
                                          width: 280.w,
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 12.w,
                                            vertical: 8.h,
                                          ),
                                          decoration: BoxDecoration(
                                            color: const Color.fromARGB(
                                              255,
                                              50,
                                              45,
                                              45,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  fileName,
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 14.sp,
                                                  ),
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                              IconButton(
                                                icon: const Icon(
                                                  Icons.cancel,
                                                  color: Colors.red,
                                                ),
                                                onPressed: () {
                                                  // إيقاف وتنظيف الفيديو من الذاكرة
                                                  videoCtrl.stopAndClear();
                                                  // حذف الملف من كنترولر الصور لحتى يرجع يظهر زر الرفع
                                                  imageController.removeVideo();
                                                },
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    );
                                  }
                                }),
                              ],
                            ),
                          ),
                          SizedBox(height: 30.h),
                          InkWell(
                            onTap: () {
                              Get.defaultDialog(
                                backgroundColor: const Color.fromARGB(
                                  255,
                                  52,
                                  45,
                                  45,
                                ),
                                title: "Chosse Becarfuly",
                                titleStyle: TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                                content: StatefulBuilder(
                                  // 🌟 الحل هون: أضفنا StatefulBuilder
                                  builder:
                                      (
                                        BuildContext context,
                                        StateSetter dialogSetState,
                                      ) {
                                        // استخدمنا dialogSetState عشان نحدث الديالوج لحاله
                                        return Container(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              ListTile(
                                                title: MyText(
                                                  yourtext:
                                                      "Do You Want To Publish That For All User : That's Cost 5 \$",
                                                  fontFamily: "Manrope",
                                                  fontStyle: FontStyle.normal,
                                                  textColor:
                                                      const Color.fromARGB(
                                                        115,
                                                        210,
                                                        196,
                                                        196,
                                                      ),
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              Row(
                                                children: [
                                                  Container(
                                                    margin: EdgeInsets.only(
                                                      left: 10,
                                                    ),
                                                    child: Radiolist(
                                                      number: 1,
                                                      groupValue: stateOrder,
                                                      onChanged: (value) {
                                                        dialogSetState(() {
                                                          stateOrder = value!;
                                                          repricing = 1;
                                                        });
                                                      },
                                                    ),
                                                  ),
                                                  MyText(
                                                    yourtext: "Yes",
                                                    fontFamily: "Manrope",
                                                    fontStyle: FontStyle.normal,
                                                    textColor:
                                                        const Color.fromARGB(
                                                          255,
                                                          255,
                                                          255,
                                                          253,
                                                        ),
                                                    fontSize: 16.sp,
                                                    fontWeight: FontWeight(1),
                                                  ),
                                                  Container(
                                                    margin: EdgeInsets.only(
                                                      left: 30,
                                                    ),
                                                    child: Radiolist(
                                                      number: 2,
                                                      groupValue: stateOrder,
                                                      onChanged: (value) {
                                                        dialogSetState(() {
                                                          stateOrder = value!;
                                                          repricing = 0;
                                                        });
                                                      },
                                                    ),
                                                  ),
                                                  MyText(
                                                    yourtext: "No",
                                                    fontFamily: "Manrope",
                                                    fontStyle: FontStyle.normal,
                                                    textColor:
                                                        const Color.fromARGB(
                                                          255,
                                                          255,
                                                          255,
                                                          253,
                                                        ),
                                                    fontSize: 16.sp,
                                                    fontWeight: FontWeight(1),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(height: 20.h),
                                              ListTile(
                                                title: MyText(
                                                  yourtext:
                                                      "Do You Want To Let Users Discuse With you about Price For This Instrument ",
                                                  fontFamily: "Manrope",
                                                  fontStyle: FontStyle.normal,
                                                  textColor:
                                                      const Color.fromARGB(
                                                        115,
                                                        210,
                                                        196,
                                                        196,
                                                      ),
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              Row(
                                                children: [
                                                  Container(
                                                    margin: EdgeInsets.only(
                                                      left: 10,
                                                    ),
                                                    child: Radiolist(
                                                      number: 1,
                                                      groupValue: statePricer,
                                                      onChanged: (value) {
                                                        dialogSetState(() {
                                                          statePricer = value!;
                                                          repricing = 1;
                                                        });
                                                      },
                                                    ),
                                                  ),
                                                  MyText(
                                                    yourtext: "Yes",
                                                    fontFamily: "Manrope",
                                                    fontStyle: FontStyle.normal,
                                                    textColor:
                                                        const Color.fromARGB(
                                                          255,
                                                          255,
                                                          255,
                                                          253,
                                                        ),
                                                    fontSize: 16.sp,
                                                    fontWeight: FontWeight(1),
                                                  ),
                                                  Container(
                                                    margin: EdgeInsets.only(
                                                      left: 30,
                                                    ),
                                                    child: Radiolist(
                                                      number: 2,
                                                      groupValue: statePricer,
                                                      onChanged: (value) {
                                                        dialogSetState(() {
                                                          statePricer = value!;
                                                          repricing = 0;
                                                        });
                                                      },
                                                    ),
                                                  ),
                                                  MyText(
                                                    yourtext: "No",
                                                    fontFamily: "Manrope",
                                                    fontStyle: FontStyle.normal,
                                                    textColor:
                                                        const Color.fromARGB(
                                                          255,
                                                          255,
                                                          255,
                                                          253,
                                                        ),
                                                    fontSize: 16.sp,
                                                    fontWeight: FontWeight(1),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(height: 20.h),
                                              InkWell(
                                                onTap: () {
                                                  print(
                                                    "//////////////////////////////",
                                                  );
                                                  print(
                                                    imageController.imageName1,
                                                  );

                                                  print(videoCtrl.video);
                                                  controllerAPI.addInstrument(
                                                    title:
                                                        textEditingControllerForTitle
                                                            .text,
                                                    description:
                                                        textEditingControllerForDescription
                                                            .text,
                                                    image1: imageController
                                                        .imageName1,
                                                    image2: imageController
                                                        .imageName2,
                                                    image3: imageController
                                                        .imageName3,
                                                    audio: audioController
                                                        .selectedAudioFile,
                                                    video: videoCtrl.video,
                                                    is_for_sale:
                                                        instrumentType2,
                                                    is_for_rent:
                                                        instrumentType1,
                                                    count: int.parse(
                                                      textEditingControllerForNumberOfInst
                                                          .text,
                                                    ),
                                                    condition:
                                                        instrumentCondition,
                                                    sale_price:
                                                        double.tryParse(
                                                          textEditingControllerForSell
                                                              .text,
                                                        ) ??
                                                        0.0,
                                                    rent_price_daily:
                                                        double.tryParse(
                                                          textEditingControllerForRent
                                                              .text,
                                                        ) ??
                                                        0.0,
                                                    announcement: announcement,
                                                    repricing: repricing,
                                                  );
                                                },
                                                child: Center(
                                                  child: buttonHelper(
                                                    high: 50.h,
                                                    width: 280.w,
                                                    color: Color(0xffD4AF37),
                                                    text: "Confirm",
                                                    textsize: 16.sp,
                                                    BorderColor: Color(
                                                      0xffD4AF37,
                                                    ),
                                                    textcolor: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                ),
                              );
                            },
                            child: buttonHelper(
                              high: 50.h,
                              width: 280.w,
                              color: Color(0xffD4AF37),
                              text: "Upload Instrument",
                              textsize: 16.sp,
                              BorderColor: Color(0xffD4AF37),
                              textcolor: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 30.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
