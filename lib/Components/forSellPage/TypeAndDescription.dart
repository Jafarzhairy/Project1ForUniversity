import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Components/appTextFieldInSell.dart';
import 'package:ouron/Components/textFormField.dart';

// 🌟 تأكد من مسار الكنترولر عندك
import 'package:ouron/Controller/SellController.dart';

// 🌟 حولناها لـ StatelessWidget
class Type_And_Description extends StatelessWidget {
  const Type_And_Description({super.key});

  // 🌟 نقلنا مصفوفة الآلات لداخل الكلاس لتكون محمية ومنظمة (Encapsulation)
  final List<String> instrumentTypes = const [
    "Piano",
    "Guitar",
    "Violin",
    "Drum",
    "Saxophone",
    "Flute",
    "Bass Guitar",
    "Cello",
    "Trumpet",
  ];

  @override
  Widget build(BuildContext context) {
    // 🌟 استدعاء الكنترولر الأساسي
    final SellController sellCtrl = Get.find<SellController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyText(
          yourtext: "List New Instrument".tr,
          fontFamily: "Manrope",
          fontStyle: FontStyle.normal,
          textColor: MyColor.colorForTextInSell,
          fontSize: 24.sp,
          fontWeight: FontWeight.w800,
        ),
        SizedBox(height: 24.h),
        SizedBox(
          child: AppTextFieldInSell(
            textEditingController: sellCtrl.titleController, // 👈 من الكنترولر
            title: "Instrument Type".tr,
            hint: "Choose Your Instrument Type".tr,

            // 💡 تصحيح إملائي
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
                      color: const Color.fromARGB(255, 50, 45, 45),
                    ),
                    padding: EdgeInsets.all(16.r),
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: instrumentTypes.length,
                      separatorBuilder: (context, index) =>
                          const Divider(color: Color(0xff000000)),
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text(
                            instrumentTypes[index],
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: MyColor.colorForTextInSell,
                            ),
                          ),
                          onTap: () {
                            // 👈 تحديث القيمة بالكنترولر
                            sellCtrl.titleController.text =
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
          yourtext: "Description".tr,
          fontFamily: "Manrope",
          fontStyle: FontStyle.normal,
          textColor: MyColor.colorForTextListAddNewInstrumentInSell,
          fontSize: 16.sp,
          fontWeight: FontWeight.w800,
        ),
        SizedBox(height: 8.h),

        textFormField(
          hint: "Describe the condition, history, and tone..."
              .tr, // 💡 ترتيب النص بشكل أجمل
          controller: sellCtrl.descController, // 👈 من الكنترولر
          key1: sellCtrl.keyForDescription, // 👈 من الكنترولر
          fontSize: 16.sp,
          height: 100.h,
          width: 280.w,
          color: MyColor.colorForTextListAddNewInstrumentInSell,
        ),
      ],
    );
  }
}
