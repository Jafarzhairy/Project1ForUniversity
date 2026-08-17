// import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
// import 'package:ouron/Components/BottomNavigatorBar.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';
import 'package:ouron/Controller/AudioController.dart';
import 'package:ouron/Controller/ControllerAPI.dart';
import 'package:ouron/Controller/SellerProfileController.dart';
import 'package:ouron/view/ShopDetails.dart';

Sellerprofilecontroller sellerProfileController = Get.put(
  Sellerprofilecontroller(),
);
@immutable
class Helperclassforshop extends StatefulWidget {
  final int idSeller;
  final List listOfImage;
  final String name;
  final String description;
  final double price;
  final String audioPath;
  final String videoPath;
  bool isFavorite = false;
  final int id;
  final String nameOwner;
  Helperclassforshop({
    super.key,
    required this.listOfImage,
    required this.name,
    required this.price,
    required this.audioPath,
    required this.isFavorite,
    required this.id,
    required this.nameOwner,
    required this.description,
    required this.videoPath, required this.idSeller,
  });

  @override
  State<Helperclassforshop> createState() => _HelperclassforshopState();
}

class _HelperclassforshopState extends State<Helperclassforshop> {
  int currentIndex = 0;
  int currentImage = 0;
  ControllerAPI controllerAPI = Get.find<ControllerAPI>();
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        sellerProfileController.getSellerProfile(widget.idSeller);
        Get.to(
          Shopdetails(
            idSeller: widget.idSeller,
            productId: widget.id,
            title: widget.name,
            nameOfOwner: widget.nameOwner,
            price: widget.price,
            description: widget.description,
            video: widget.videoPath,

            image: widget.listOfImage[0],
          ),
        );
        print("===================================================");
        print(widget.videoPath);
      },
      child: SingleChildScrollView(
        physics: NeverScrollableScrollPhysics(),
        child: SizedBox(
          height: 438.h,
          width: 342.w,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  SizedBox(
                    height: 366.h,
                    width: 342.w,
                    child: PageView.builder(
                      onPageChanged: (value) {
                        setState(() {
                          currentImage = value;
                        });
                      },
                      itemCount: widget.listOfImage.length,
                      itemBuilder: (context, index) => ClipRRect(
                        borderRadius: BorderRadius.circular(12.r),
                        child: Image.network(widget.listOfImage[index]),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 13.w,
                    top: 10.h,
                    child: Container(
                      height: 40.h,
                      width: 40.w,
                      // padding: EdgeInsets.all(8.w),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(
                          0.5,
                        ), // خلفية شفافة لتبين
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: (widget.isFavorite)
                            ? Icon(
                                Icons.favorite,
                                color: Colors.red,
                                size: 24.sp,
                              )
                            : Icon(
                                Icons.favorite_border,
                                color: Colors.white,
                                size: 24.sp,
                              ),
                        onPressed: () {
                          setState(() {
                            controllerAPI.favoriteProduct(widget.id);

                            widget.isFavorite = !widget.isFavorite;
                          });
                        },
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 10.h,
                    right: 10.w,
                    // إذا المسار فاضي، ما بنعرض زر الصوت أبداً
                    child: widget.audioPath.isEmpty
                        ? SizedBox.shrink()
                        : GetBuilder<AudioController>(
                            builder: (controller) {
                              bool isPlaying =
                                  controller.audioPath == widget.audioPath;
                              return GestureDetector(
                                onTap: () =>
                                    controller.toggleAudio(widget.audioPath),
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
                    yourtext: "\$${widget.price}",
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
      ),
    );
  }
}
