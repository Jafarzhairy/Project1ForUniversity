import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:ouron/Controller/SettingController/settingController.dart';
import 'package:ouron/Controller/VideoController.dart';
import 'package:video_player/video_player.dart';

class VideoView extends StatelessWidget {
  
  late final String videoUrl;
  final VideoController controller = Get.put(VideoController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsController1>(builder: (controller2) => 
       Scaffold(
        body: Center(
          child: Obx(() {
            // إذا لم يتم اختيار فيديو أو لم يتم التهيئة بعد
            if (!controller.isInitialized.value) {
              return ElevatedButton(
                onPressed: () {
                  // هنا تفترض أنك حصلت على ملف فيديو (مثلاً باستخدام image_picker)
                  // controller.initializeVideo(file); 
                },
                child: Text("اختر فيديو"),
              );
            }
      
            // إذا الفيديو جاهز، نعرض التصميم المطلوب في صورة watermarked_img_9418714822190765134.png
            return Container(
              width: 350,
              height: 200,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Stack(
                  children: [
                    // عرض الفيديو
                    GestureDetector(
                      onTap: () => controller.toggleVideo(), // تشغيل/إيقاف عند اللمس
                      child: SizedBox.expand(
                        child: FittedBox(
                          fit: BoxFit.cover,
                          child: SizedBox(
                            width: controller.videoPlayerController!.value.size.width,
                            height: controller.videoPlayerController!.value.size.height,
                            child: VideoPlayer(controller.videoPlayerController!),
                          ),
                        ),
                      ),
                    ),
      
                    // الطبقة الجمالية (البادج الأسود) كما في الصورة
                    Positioned(
                      bottom: 12,
                      right: 12,
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '4K • 24:15', // يمكنك استبدالها بـ controller.videoPlayerController!.value.duration
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}