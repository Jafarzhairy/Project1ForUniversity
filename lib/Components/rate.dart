// 🌟 الدالة المسؤولة عن ظهور ديالوج التقييم
  import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

Future<void> showRatingDialog(BuildContext context) async {
    // عرفنا المتغير هون لحتى الدالة تشتغل بأي مكان حتى لو الكلاس StatelessWidget
    double rateValue = 0.0; 

    return await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        insetPadding: EdgeInsets.zero, 
        backgroundColor: Colors.transparent,
        content: StatefulBuilder(
          builder: (context, setState) {
            return Container(
              decoration: const BoxDecoration(
                color: Color(0xffffffff),
                borderRadius: BorderRadius.all(Radius.circular(15)),
              ),
              height: 200,
              width: 250,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 15),
                  Container(
                    alignment: Alignment.center,
                    width: 250,
                    height: 20,
                    child: const Text(
                      "Rate this Order", // فيك تعدل النص
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color.fromARGB(255, 80, 64, 8),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  
                  // طباعة الرقم فوق النجوم
                  Container(
                    margin: const EdgeInsets.only(left: 30),
                    child: Text(
                      "Rating ${(rateValue).toStringAsFixed(0)}",
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.amber,
                      ),
                    ),
                  ),
                  
                  // 🌟 شريط النجوم
                  Center(
                    child: RatingBar.builder(
                      updateOnDrag: true,
                      itemBuilder: (context, index) {
                        return const Icon(Icons.star, color: Colors.amber);
                      },
                      minRating: 1,
                      onRatingUpdate: (rating) {
                        setState(() {
                          rateValue = rating.toDouble();
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 20),

                  // 🌟 زر تأكيد التقييم
                  GestureDetector(
                    onTap: () {
                      print("التقييم الذي اختاره المستخدم: $rateValue");
                      // 💡 هون بتستدعي دالة الكنترولر لتبعت التقييم للباك إند
                      // مثلاً: controllerAPI.sendRate(rateValue);

                      Navigator.pop(context); // لإغلاق الديالوج
                    },
                    child: Container(
                      alignment: Alignment.center, 
                      decoration: const BoxDecoration(
                        color: Color.fromARGB(255, 247, 227, 227),
                        borderRadius: BorderRadius.all(Radius.circular(13)),
                      ),
                      margin: const EdgeInsets.only(left: 160),
                      height: 25,
                      width: 80,
                      child: const Text(
                        "Confirm Rate",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.amber,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }