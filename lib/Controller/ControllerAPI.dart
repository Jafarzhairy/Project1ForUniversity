import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;
import 'package:ouron/Components/ForgetPassword/ForOTP.dart';
import 'package:ouron/Components/ForgetPassword/NewPassswordDialog.dart';
import 'package:ouron/Components/HelperForNotefecation.dart';
import 'package:ouron/Components/URLFromBackEnd.dart';
import 'package:ouron/Controller/AudioController.dart';
import 'package:ouron/Controller/ControllerNotefecation.dart';
import 'package:ouron/Controller/ControllerimagePicker.dart';
import 'package:ouron/Controller/SellController.dart';
import 'package:ouron/Controller/ShopController.dart';
import 'package:ouron/view/Log_In.dart';
import 'package:ouron/view/Shared_Pref.dart';

class ControllerAPI extends GetxController {
  int shopLastPage = 1;
  var notificationsList = <Helperfornotefecation>[].obs;
  NotificationController con = Get.put(NotificationController());
  // int unreadCount = 0;
  File? idCardImage;
  File? personalImage;
  double balanced = 0;
  String name = "";
  String imagePersonal = "";
  var title = "";
  String? token = "";
  String email1 = "";
  String tokenAG = "";
  bool isFavorite = false;
  bool isLoadingForCart = true;
  List<dynamic> productsList = [];
  List<dynamic> favoritsList = [];
  List<dynamic> cartList = [];
  List<dynamic> infoSeller1 = [];
  String emailPassword = "";
  bool isLoadingSellerInfo = true; // 🌟 ضفنا هاد المتغير
  double totalPriceForCart = 0;
  bool ifYouHaveAccountWithGoogle = false;
  SellController sellController = Get.put(SellController());
  ControllerimagePicker imagesAndVideos = Get.put(ControllerimagePicker());
  // AudioController clearAudio = Get.put(AudioController());
  Future<void> apiForLogIn({
    required TextEditingController email,
    required TextEditingController password,
  }) async {
    try {
      var respone = await http.post(
        Uri.parse("$urlForBack/login"),
        body: json.encode({"email": email.text, "password": password.text}),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
      );

      if (respone.statusCode == 200) {
        final data = json.decode(respone.body);
        final Map<String, dynamic> infoLogIn = data;
        print(infoLogIn);
        // 🌟 بناخذ التوكن وبنحفظه فوراً بالذاكرة
        String fetchedToken = infoLogIn["token"];
        Shared_Pred.setStringData(key: 'token', value: fetchedToken);
        Shared_Pred.setStringData(
          key: "user_id",
          value: data['user']['id'].toString(),
        );
        print(
          "888888888888888888888888888888888888888888888888888888888888888888888888",
        );
        print(Shared_Pred.getStringData(key: "user_id"));
        print(
          "888888888888888888888888888888888888888888888888888888888888888888888888",
        );
        name = infoLogIn["user"]["name"];
        email1 = infoLogIn["user"]["email"];
        Shared_Pred.setStringData(key: 'name', value: name);
        Shared_Pred.setStringData(key: 'email', value: email1);
        imagePersonal = "";
        Get.put(ShopController()).fetchDataAndShow();
        if (Get.isRegistered<NotificationController>()) {
          Get.find<NotificationController>().startNotificationFlow();
        } else {
          Get.put(NotificationController());
        }
        infoSeller();
        apiForShop();
        Get.offAllNamed("/MainScreen");
      } else {
        final res = jsonDecode(respone.body);
        final Map<String, dynamic> data = res;
        Get.snackbar("error", data["message"], backgroundColor: Colors.red);
      }
    } catch (e) {
      print(e);
    }
    update();
  }

  //For shop
  // Future<void> apiForShop() async {
  //   token =
  //       (Shared_Pred.getStringData(key: "token") == null ||
  //           Shared_Pred.getStringData(key: "token") == "")
  //       ? (Shared_Pred.getStringData(key: "tokenAG"))
  //       : Shared_Pred.getStringData(key: "token");

  //   try {
  //     var respone = await http.get(
  //       Uri.parse("$urlForBack/products-for-sale"),
  //       headers: {
  //         "Accept-Language": Shared_Pred.getStringData(key: "lanapp") == "ar"
  //             ? "ar"
  //             : "en",
  //         "Authorization": "Bearer $token",
  //         "Content-Type": "application/json",
  //         "Accept": "application/json",
  //       },
  //     );

  //     if (respone.statusCode == 200) {
  //       final data = json.decode(respone.body);
  //       productsList = data['data'];
  //       print(productsList);
  //       print("تم جلب المنتجات بنجاح");
  //       update();
  //     } else {
  //       final res = jsonDecode(respone.body);
  //       final Map<String, dynamic> data = res;
  //       Get.snackbar("error", data["message"], backgroundColor: Colors.red);
  //     }
  //   } catch (e) {
  //     print(e);
  //   }
  //   // getFavourits();
  //   update();
  // }
  // 🌟 1. ضفنا {int page = 1} لتستقبل رقم الصفحة، وبتكون 1 بشكل افتراضي
  Future<void> apiForShop({int page = 1}) async {
    String? token =
        (Shared_Pred.getStringData(key: "token") == null ||
            Shared_Pred.getStringData(key: "token") == "")
        ? (Shared_Pred.getStringData(key: "tokenAG"))
        : Shared_Pred.getStringData(key: "token");

    try {
      var respone = await http.get(
        // 🌟 2. ضفنا ?page=$page للرابط
        Uri.parse("$urlForBack/products-for-sale?page=$page"),
        headers: {
          "Accept-Language": Shared_Pred.getStringData(key: "lanapp") == "ar"
              ? "ar"
              : "en",
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
      );

      if (respone.statusCode == 200) {
        final data = json.decode(respone.body);

        // 🌟 3. اللوجيك تبع التحديث والإضافة
        if (page == 1) {
          final data = json.decode(respone.body);
          productsList = data['data'];
          productsList = data['data']; // إحلال كامل للبيانات (Refresh)
        } else {
          productsList.addAll(
            data['data'],
          ); // إضافة على البيانات القديمة (Load More)
        }

        // 🌟 4. حفظ آخر صفحة من السيرفر
        shopLastPage = data['meta']['last_page'] ?? 1;

        print("✅ تم جلب المنتجات بنجاح للصفحة رقم: $page");
        update();
      } else {
        final res = jsonDecode(respone.body);
        Get.snackbar(
          "error",
          res["message"] ?? "مشكلة بالسيرفر",
          backgroundColor: Colors.red,
        );
      }
    } catch (e) {
      print("❌ خطأ بالاتصال: $e");
    }
    update();
  }

  Future<void> addInstrument({
    required String title,
    required String description,
    required File? image1,
    required File? image2,
    required File? image3,
    // required File? audio,
    required File? video,
    required int is_for_sale,
    required int is_for_rent,
    required int count,
    required String condition,
    required double sale_price,
    required double rent_price_daily,
    required int announcement,
    required int repricing,
    required String governorate, // 🌟 ضفنا المحافظة هون
    required String office, // 🌟 ضفنا المكتب هون
  }) async {
    print(announcement);
    print(repricing);
    // token = (Shared_Pred.getStringData(key: "token") == null)
    //     ? (Shared_Pred.getStringData(key: "tokenAG"))
    //     : Shared_Pred.getStringData(key: "token");
    Get.dialog(
      const Center(
        child: CircularProgressIndicator(
          color: Color.fromARGB(255, 11, 114, 179), // لونك الذهبي
        ),
      ),
      barrierDismissible:
          false, // 👈 هي بتمنع المستخدم يسكر الدويرة إذا كبس برا بالغلط!
    );
    try {
      String? token12 =
          (Shared_Pred.getStringData(key: "token") == null ||
              Shared_Pred.getStringData(key: "token") == "")
          ? (Shared_Pred.getStringData(key: "tokenAG"))
          : Shared_Pred.getStringData(key: "token");
      var request = http.MultipartRequest(
        'POST',
        Uri.parse("$urlForBack/create-product"),
      );

      request.headers.addAll({
        "Accept-Language": Shared_Pred.getStringData(key: "lanapp") == "ar"
            ? "ar"
            : "en",
        "Authorization": "Bearer $token12",
        "Accept": "application/json",
      });

      request.fields['title'] = title;
      request.fields['announcement'] = announcement.toString();
      request.fields['repricing'] = repricing.toString();
      request.fields['description'] = description;
      request.fields['is_for_sale'] = is_for_sale.toString();
      request.fields['sale_price'] = sale_price.toString();
      request.fields['is_for_rent'] = is_for_rent.toString();
      request.fields['rent_price_daily'] = rent_price_daily.toString();
      request.fields['count'] = count.toString();
      request.fields['condition'] = condition;
      request.fields['governorate'] = governorate;
      request.fields['office'] = office;
      // 1. تعبئة الصورة الأولى
      if (image1 != null) {
        request.files.add(
          await http.MultipartFile.fromPath('image1', image1.path),
        );
      }

      if (image2 != null) {
        request.files.add(
          await http.MultipartFile.fromPath('image2', image2.path),
        );
      }

      if (image3 != null) {
        request.files.add(
          await http.MultipartFile.fromPath('image3', image3.path),
        );
      }

      if (video != null) {
        request.files.add(
          await http.MultipartFile.fromPath('video', video.path),
        );
      }

    

      var streamedResponse = await request.send();

      var response = await http.Response.fromStream(streamedResponse);
      if (Get.isDialogOpen == true) {
        Get.back();
      }
      if (response.statusCode == 201 || response.statusCode == 200) {
        Get.snackbar(
          "Success",
          "Upload succeeded, please wait until admin accepts your Order",
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: Duration(seconds: 8),
        );
        if (Get.isRegistered<ShopController>()) {
          Get.find<ShopController>().fetchDataAndShow();
        }
        sellController.clearAllFields();
        imagesAndVideos.clearMedia();
        // clearAudio.clearAudio();
        // 🌟 بعد نجاح الرفع، نفضي الحقول فوراً
        await apiForShop();
      } else {
        // حالة الفشل
        final Map<String, dynamic> data = jsonDecode(response.body);
        print(data["message"]);
        Get.snackbar(
          "Error",
          data["message"] ?? "حدث خطأ غير معروف",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar("error1", e.toString(), backgroundColor: Colors.red);
      print(e);
    } finally {
      // 🌟 السحر التاني هون: إغلاق الدويرة بعد ما يخلص الطلب (نجح أو فشل)
      if (Get.isDialogOpen == true) {
        Get.back(); // هي الدالة بتسكر الديالوج تبع الدويرة
      }
    }
    update();
  }

  Future<void> favoriteProduct(int productId) async {
    // 🌟 1. التوكن المحلي المضمون
    String? token =
        (Shared_Pred.getStringData(key: "token") == null ||
            Shared_Pred.getStringData(key: "token") == "")
        ? (Shared_Pred.getStringData(key: "tokenAG"))
        : Shared_Pred.getStringData(key: "token");

    try {
      // 🌟 2. رجعتلك الرابط تبعك والـ body الأساسي متل ما كانوا!
      var response = await http.post(
        Uri.parse("$urlForBack/favorite"),
        headers: {
          "Accept-Language": Shared_Pred.getStringData(key: "lanapp") == "ar"
              ? "ar"
              : "en",
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode({"productId": productId}), // 👈 كودك الأساسي
      );

      if (response.statusCode == 200) {
        // 🌟 1. تعديل القلب بصفحة المتجر (Shop)
        int shopIndex = productsList.indexWhere((p) => p['id'] == productId);
        if (shopIndex != -1) {
          productsList[shopIndex]['is_favorite'] =
              !productsList[shopIndex]['is_favorite'];
        }

        // 🌟 2. حذف العنصر من صفحة المفضلة (Favorite) فوراً إذا شلنا القلب
        favoritsList.removeWhere((fav) => fav['id'] == productId);

        // 🌟 3. تحديث الشاشات لتظهر النتيجة فوراً
        update(); // بحدث شاشة المفضلة
        if (Get.isRegistered<ShopController>()) {
          Get.find<ShopController>().update(); // بحدث شاشة المتجر
        }
      } else {
        final Map<String, dynamic> data = jsonDecode(response.body);
        Get.snackbar(
          "Error",
          data["message"] ?? "Failed to add product to favorites.",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar("Error", e.toString(), backgroundColor: Colors.red);
    }

    update();
  }

  Future<void> Log_Out() async {
    try {
      var respon = await http.post(
        Uri.parse("$urlForBack/logout"),
        headers: {
          "Authorization": "Bearer $token",
          "Accept-Language": Shared_Pred.getStringData(key: "lanapp") == "ar"
              ? "ar"
              : "en",
        },
      );

      if (respon.statusCode == 200) {
        // 1. مسح الداتا من الذاكرة المحلية
        Shared_Pred.removeStringData(key: 'token');
        Shared_Pred.removeStringData(key: 'tokenAG');
        Shared_Pred.removeStringData(key: 'user_id');

        // 2. 🌟 تدمير الكنترولرات بالقوة (force: true) لحتى نضمن إنهم انحذفوا حتى لو كانوا Permanent
        Get.delete<NotificationController>(force: true);
        // Get.delete<ControllerAPI>(force: true);
        Get.delete<ShopController>(force: true);

        // 3. إظهار رسالة النجاح
        Get.snackbar(
          "LogOut",
          "Logged out successfully",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        // 4. 🌟 إجباري: فك التعليق عن هاد السطر! (حط اسم شاشة تسجيل الدخول تبعك بدال LoginScreen)
        Get.offAll(() => Log_In());
      }
    } catch (e) {
      Get.snackbar("Error", e.toString(), backgroundColor: Colors.red);
    }
    // update();
  }

  Future<void> getFavourits() async {
    // 🌟 1. التوكن المضمون هون كمان!
    String? token =
        (Shared_Pred.getStringData(key: "token") == null ||
            Shared_Pred.getStringData(key: "token") == "")
        ? (Shared_Pred.getStringData(key: "tokenAG"))
        : Shared_Pred.getStringData(key: "token");

    try {
      var response = await http.get(
        Uri.parse("$urlForBack/favorites"), // 👈 تأكد من رابط جلب المفضلة تبعك
        headers: {
          "Accept-Language": Shared_Pred.getStringData(key: "lanapp") == "ar"
              ? "ar"
              : "en",
          "Authorization": "Bearer $token", // 🌟 هلق صار ينبعت نظامي
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        favoritsList =
            data['data']; // تأكد من الـ JSON تبعك إذا الداتا جوا 'data'
        update();
      } else {
        print("❌ خطأ بجلب المفضلة: ${response.statusCode}");
      }
    } catch (e) {
      print("❌ خطأ بالاتصال: $e");
    }
  }

  Future<void> viewCart() async {
    // isLoadingForCart = true;
    token =
        (Shared_Pred.getStringData(key: "token") == null ||
            Shared_Pred.getStringData(key: "token") == "")
        ? (Shared_Pred.getStringData(key: "tokenAG"))
        : Shared_Pred.getStringData(key: "token");
    try {
      var res = await http.get(
        Uri.parse("$urlForBack/Cart/view"),
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
          "Accept-Language": Shared_Pred.getStringData(key: "lanapp") == "ar"
              ? "ar"
              : "en",
        },
      );

      if (res.statusCode == 200) {
        final data = json.decode(res.body);
        cartList = data['data'];
        totalPriceForCart = double.parse(
          data['grand_total'].toStringAsFixed(2),
        );
      } else {
        final Map<String, dynamic> data = jsonDecode(res.body);
        Get.snackbar(
          "Error",
          data["message"] ?? "Failed to fetch cart data.",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print(e.toString());
      Get.snackbar("error", e.toString(), backgroundColor: Colors.red);
    } finally {
      isLoadingForCart = false; // بس يخلص الريكويست بنطفي التحميل
      update(); // منحدث الواجهة
    }
    update();
  }

  Future<void> deleteItem(List<dynamic> id) async {
    try {
      var response = await http.delete(
        Uri.parse("$urlForBack/Cart/delete"),
        headers: {
          "Accept-Language": Shared_Pred.getStringData(key: "lanapp") == "ar"
              ? "ar"
              : "en",
          "Authorization": "Bearer $token",
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
        body: jsonEncode({'cart_ids': id}),
      );

      // 3. فحص حالة الرد (200 أو 204 بيعنوا نجاح الحذف غالباً)
      if (response.statusCode == 200 || response.statusCode == 204) {
        Get.snackbar(
          "Success",
          "تم الحذف بنجاح",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        await viewCart();
        // 🌟 خطوة سحرية: ارجع استدعي دالة جلب البيانات لتتحدث الشاشة ويختفي العنصر
        // await apiForShop();
      } else {
        // حالة الفشل
        final Map<String, dynamic> data = jsonDecode(response.body);
        Get.snackbar(
          "Error",
          data["message"] ?? "حدث خطأ أثناء الحذف",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar("Error", e.toString(), backgroundColor: Colors.red);
      print(e);
    }

    // لتحديث الواجهات
    update();
  }

  // 1. التعريف بالطريقة الحديثة (الإصدار 7.0+)
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  // 2. دالة التهيئة (Initialization) يجب استدعاؤها أولاً
  Future<void> initGoogleAuth() async {
    await _googleSignIn.initialize(
      serverClientId:
          "698229233381-g4qg2tuifeccohnh2msq1e7hqo42khns.apps.googleusercontent.com",
    );
  }

  // 3. دالة تسجيل الدخول الأساسية
  Future<void> loginWithGoogle() async {
    try {
      // يجب استدعاء التهيئة أولاً قبل أي شيء
      await initGoogleAuth();

      // التحديث الجديد: استخدام authenticate() لفتح نافذة جوجل للمستخدم
      final GoogleSignInAccount? googleUser = await _googleSignIn.authenticate(
        scopeHint: ['email', 'profile'],
      );

      // إذا قام المستخدم بالضغط خارج النافذة
      if (googleUser == null) {
        print('تم إلغاء تسجيل الدخول');
        return;
      }

      // --- التحديث الجديد: جلب التوكن عبر authorizationClient ---
      final authClient = await googleUser.authorizationClient.authorizeScopes([
        'email',
        'profile',
      ]);

      final String providerToken = authClient.accessToken;
      // ---------------------------------------------------------

      // if (providerToken == null) {
      //   print('فشل الحصول على التوكن من جوجل');
      //   Get.snackbar(
      //     "Error",
      //     "فشل الحصول على مصادقة جوجل",
      //     backgroundColor: Colors.red,
      //     colorText: Colors.white,
      //   );
      //   return;
      // }

      // 4. إرسال التوكن إلى سيرفر لارفيل
      // ملاحظة: استبدل الرابط أدناه بالرابط الخاص بك أو بمتغير urlForBack
      print("object**************************************************");
      final Uri apiUrl = Uri.parse('$urlForBack/auth/google');

      var response = await http.post(
        apiUrl,
        headers: {
          "Accept-Language": Shared_Pred.getStringData(key: "lanapp") == "ar"
              ? "ar"
              : "en",
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({'provider_token': providerToken}),
      );

      final Map<String, dynamic> responseData = jsonDecode(response.body);

      // 5. معالجة الاستجابة القادمة من الباك إند
      if (response.statusCode == 200) {
        tokenAG = responseData['token'];
        Shared_Pred.setStringData(key: 'tokenAG', value: tokenAG);
        // حفظ التوكن في الذاكرة
        // حالة النجاح
        // String sanctumToken = responseData['token'];//

        // هنا تضع كود حفظ التوكن في الجهاز حسب طريقتك
        // Shared_Pred.setStringData(key: 'token', value: sanctumToken);
        // token = sanctumToken;

        print('تم الدخول بحساب جوجل بنجاح!');

        Get.snackbar(
          backgroundColor: const Color.fromARGB(255, 27, 47, 4),
          "",
          "",
          titleText: Text("Success ", style: TextStyle(color: Colors.white)),
          messageText: Text(
            "Welcome with us ",
            style: TextStyle(
              color: const Color.fromARGB(31, 0, 0, 0),
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
        Get.offAllNamed("/MainScreen");
        // التوجيه للشاشة الرئيسية
      } else if (response.statusCode == 403) {
        // حالة الحساب قيد المراجعة أو معطل
        print('حالة الحساب: ${responseData['message']}');
        Get.snackbar(
          "تنبيه",
          responseData['message'] ?? "الحساب قيد المراجعة",
          backgroundColor: const Color.fromARGB(255, 158, 170, 51),
          colorText: Colors.white,
        );
        await _googleSignIn.signOut();
      } else {
        // أي خطأ آخر من السيرفر
        print('خطأ من السيرفر: ${responseData['message']}');
        Get.snackbar(
          "Error",
          responseData['message'] ?? "حدث خطأ أثناء تسجيل الدخول",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        await _googleSignIn.signOut();
      }
    } catch (e) {
      print('حدث خطأ غير متوقع: $e');

      String errorString = e.toString().toLowerCase();

      // فحص الإلغاء (تم إصلاح خطأ الـ  هنا)
      if (errorString.contains('cancel') ||
          errorString.contains('12501') ||
          errorString.contains('sign_in_canceled') ||
          errorString.contains('interrupted')) {
        print("المستخدم ألغى العملية بنفسه، لا داعي لإظهار خطأ.");
      } else {
        Get.snackbar(
          "تنبيه",
          "حدث خطأ أثناء الاتصال بجوجل",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    }

    // لتحديث الواجهات إن لزم الأمر
    update();
  }

  Future<void> createWithGoogle() async {
    try {
      // يجب استدعاء التهيئة أولاً قبل أي شيء
      await initGoogleAuth();

      // التحديث الجديد: استخدام authenticate() لفتح نافذة جوجل للمستخدم
      final GoogleSignInAccount? googleUser = await _googleSignIn.authenticate(
        scopeHint: ['email', 'profile'],
      );

      // إذا قام المستخدم بالضغط خارج النافذة
      if (googleUser == null) {
        print('تم إلغاء تسجيل الدخول');
        return;
      }

      // --- التحديث الجديد: جلب التوكن عبر authorizationClient ---
      final authClient = await googleUser.authorizationClient.authorizeScopes([
        'email',
        'profile',
      ]);

      final String providerToken = authClient.accessToken;
      // ---------------------------------------------------------

      // if (providerToken == null) {
      //   print('فشل الحصول على التوكن من جوجل');
      //   Get.snackbar(
      //     "Error",
      //     "فشل الحصول على مصادقة جوجل",
      //     backgroundColor: Colors.red,
      //     colorText: Colors.white,
      //   );
      //   return;
      // }

      // 4. إرسال التوكن إلى سيرفر لارفيل
      // ملاحظة: استبدل الرابط أدناه بالرابط الخاص بك أو بمتغير urlForBack
      print("object**************************************************");
      final Uri apiUrl = Uri.parse('$urlForBack/auth/google');

      var response = await http.post(
        apiUrl,
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Accept-Language': Shared_Pred.getStringData(key: "lanapp") == "ar"
              ? "ar"
              : "en",
        },
        body: jsonEncode({'provider_token': providerToken}),
      );

      final Map<String, dynamic> responseData = jsonDecode(response.body);

      // 5. معالجة الاستجابة القادمة من الباك إند
      if (response.statusCode == 200) {
        tokenAG = responseData['token'];
        Shared_Pred.setStringData(key: 'tokenAG', value: tokenAG);
        // حفظ التوكن في الذاكرة
        // حالة النجاح
        // String sanctumToken = responseData['token'];//

        // هنا تضع كود حفظ التوكن في الجهاز حسب طريقتك
        // Shared_Pred.setStringData(key: 'token', value: sanctumToken);
        // token = sanctumToken;

        print('تم الدخول بحساب جوجل بنجاح!');
        Get.snackbar(
          duration: Duration(seconds: 2),
          "",
          "",
          titleText: Text("Success ", style: TextStyle(color: Colors.white)),
          messageText: Text(
            "You have an account right now only sign in ",
            style: TextStyle(
              color: const Color.fromARGB(31, 0, 0, 0),
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: const Color.fromARGB(255, 98, 155, 33),
        );
        Get.offAllNamed("/Login");
        // التوجيه للشاشة الرئيسية
      } else if (response.statusCode == 403) {
        // حالة الحساب قيد المراجعة أو معطل
        print('حالة الحساب: ${responseData['message']}');
        Get.snackbar(
          "تنبيه",
          responseData['message'] ?? "الحساب قيد المراجعة",
          backgroundColor: const Color.fromARGB(255, 158, 170, 51),
          colorText: Colors.white,
        );
        await _googleSignIn.signOut();
      } else {
        // أي خطأ آخر من السيرفر
        print('خطأ من السيرفر: ${responseData['message']}');
        Get.snackbar(
          "Error",
          responseData['message'] ?? "حدث خطأ أثناء تسجيل الدخول",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        await _googleSignIn.signOut();
      }
    } catch (e) {
      print('حدث خطأ غير متوقع: $e');

      String errorString = e.toString().toLowerCase();

      // فحص الإلغاء (تم إصلاح خطأ الـ  هنا)
      if (errorString.contains('cancel') ||
          errorString.contains('12501') ||
          errorString.contains('sign_in_canceled') ||
          errorString.contains('interrupted')) {
        print("المستخدم ألغى العملية بنفسه، لا داعي لإظهار خطأ.");
      } else {
        Get.snackbar(
          "تنبيه",
          "حدث خطأ أثناء الاتصال بجوجل",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    }

    // لتحديث الواجهات إن لزم الأمر
    update();
  }

  Future<void> buyCart() async {
    try {
      var res = await http.post(
        Uri.parse("$urlForBack/Cart/checkout"),
        headers: {
          "Accept-Language": Shared_Pred.getStringData(key: "lanapp") == "ar"
              ? "ar"
              : "en",
          "Authorization": "Bearer $token",
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      );

      if (res.statusCode == 200) {
        await viewCart();
        Get.snackbar(
          duration: Duration(seconds: 2),
          "",
          "",
          titleText: Text("Success ", style: TextStyle(color: Colors.white)),
          messageText: Text(
            " ",
            style: TextStyle(
              color: const Color.fromARGB(31, 0, 0, 0),
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: const Color.fromARGB(255, 98, 155, 33),
        );
      }
    } catch (e) {
      print(e.toString());
    }
  }

  Future<void> verifyOtpCode(String pinCode, String userEmail) async {
    // سحب الإيميل من الكونترولر تبع الشاشة الأولى

    // رابط الـ API تبع لارافل (تأكد من اسم المسار عندك بملف api.php)
    var url = Uri.parse('$urlForBack/password/verify-code');

    try {
      var response = await http.post(
        url,
        headers: {
          'Accept': 'application/json',
          "Accept-Language": Shared_Pred.getStringData(key: "lanapp") == "ar"
              ? "ar"
              : "en",
        },
        body: {
          'email': userEmail,
          'key': pinCode, // الكود اللي اجا من المربعات
        },
      );

      if (response.statusCode == 200) {
        // 🌟 الكود صحيح!
        Get.snackbar(
          "نجاح",
          "تم التحقق بنجاح",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        // هون بتسكر الديالوج وبتنقله لشاشة إدخال كلمة المرور الجديدة
        NewPasswordDialog.show();

        // Get.to(() => ResetPasswordScreen());
      } else {
        // الكود غلط أو منتهي الصلاحية
        Get.snackbar(
          "خطأ",
          "الكود غير صحيح أو منتهي الصلاحية",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar("مشكلة بالاتصال", "تأكد من تشغيل السيرفر المحلي");
    }
  }

  Future<void> sendEmail(String userEmail) async {
    // سحب الإيميل من الكونترولر تبع الشاشة الأولى

    // رابط الـ API تبع لارافل (تأكد من اسم المسار عندك بملف api.php)
    var url = Uri.parse('$urlForBack/password/forget');

    try {
      var response = await http.post(
        url,
        headers: {
          'Accept': 'application/json',
          "Accept-Language": Shared_Pred.getStringData(key: "lanapp") == "ar"
              ? "ar"
              : "en",
        },
        body: {
          'email': userEmail,
          // الكود اللي اجا من المربعات
        },
      );

      if (response.statusCode == 200) {
        emailPassword = userEmail;
        // 🌟 الكود صحيح!
        Get.snackbar(
          "نجاح",
          "تم التحقق بنجاح",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        // هون بتسكر الديالوج وبتنقله لشاشة إدخال كلمة المرور الجديدة
        Get.back();
        OtpDialog.show();
        // Get.to(() => ResetPasswordScreen());
      } else {
        // الكود غلط أو منتهي الصلاحية
        Get.snackbar(
          "خطأ",
          "الكود غير صحيح أو منتهي الصلاحية",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar("مشكلة بالاتصال", "تأكد من تشغيل السيرفر المحلي");
    }
  }

  Future<void> newPassword(String newPassword, String email) async {
    var url = Uri.parse('$urlForBack/password/reset');

    try {
      var response = await http.post(
        url,
        headers: {
          'Accept': 'application/json',
          "Accept-Language": Shared_Pred.getStringData(key: "lanapp") == "ar"
              ? "ar"
              : "en",
        },
        body: {'email': email, 'password': newPassword},
      );

      if (response.statusCode == 200) {
        Get.back();
        print("hghjghjgjhgjhgjhgjh");
        // 🌟 الكود صحيح!
        Get.snackbar(
          "نجاح",
          "تم تغيير كلمة المرور بنجاح",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        // 🌟 التعديل السحري هون: فك تشفير الـ JSON أولاً
        var responseBody = jsonDecode(response.body);
        String message1 = responseBody['message'];

        Get.snackbar(
          "خطأ",
          message1,
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      // 🌟 هون رح يطبعلك الخطأ الحقيقي بالـ Terminal لحتى ما تضيع
      print("========= الخطأ الحقيقي هو =========");
      print(e);

      Get.snackbar("مشكلة بالاتصال", "تأكد من تشغيل السيرفر المحلي والواي فاي");
    }
  }

  Future<void> sendTokenForVerify() async {
    // سحب الإيميل من الكونترولر تبع الشاشة الأولى

    // رابط الـ API تبع لارافل (تأكد من اسم المسار عندك بملف api.php)
    var url = Uri.parse('$urlForBack/verification1');

    try {
      String? token =
          (Shared_Pred.getStringData(key: "token") == null ||
              Shared_Pred.getStringData(key: "token") == "")
          ? (Shared_Pred.getStringData(key: "tokenAG"))
          : Shared_Pred.getStringData(key: "token");
      var response = await http.post(
        url,
        headers: {
          "Authorization": "Bearer $token",
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          "Accept-Language": Shared_Pred.getStringData(key: "lanapp") == "ar"
              ? "ar"
              : "en",
        },
      );

      if (response.statusCode == 200) {
        // 🌟 الكود صحيح!
        Get.snackbar(
          "8".tr,
          "9".tr,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        // هون بتسكر الديالوج وبتنقله لشاشة إدخال كلمة المرور الجديدة

        // Get.to(() => ResetPasswordScreen());
      } else {
        // الكود غلط أو منتهي الصلاحية
        Get.snackbar(
          "10".tr,
          "11".tr,
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar("مشكلة بالاتصال", "تأكد من تشغيل السيرفر المحلي");
    }
    update();
  }

  Future<void> sendTokenForVerifyandCode(String code) async {
    var url = Uri.parse('$urlForBack/verification2');

    try {
      String? token =
          (Shared_Pred.getStringData(key: "token") == null ||
              Shared_Pred.getStringData(key: "token") == "")
          ? (Shared_Pred.getStringData(key: "tokenAG"))
          : Shared_Pred.getStringData(key: "token");
      var response = await http.post(
        url,
        headers: {
          "Authorization": "Bearer $token",
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          "Accept-Language": Shared_Pred.getStringData(key: "lanapp") == "ar"
              ? "ar"
              : "en",
        },
        body: jsonEncode({'key': code}),
      );

      if (response.statusCode == 200) {
        // 🌟 إذا الكود صح، منكمل لرفع الصور ومنرجع نتيجة الرفع
        await verify();
      } else {
        Get.snackbar(
          "10".tr,
          "11".tr,
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
        // 🌟 فشل
      }
    } catch (e) {
      Get.snackbar("مشكلة بالاتصال", "تأكد من تشغيل السيرفر المحلي");
      // 🌟 فشل
    }
    update();
  }

  Future<void> verify() async {
    var url = Uri.parse('$urlForBack/verification3');

    try {
      String? token =
          (Shared_Pred.getStringData(key: "token") == null ||
              Shared_Pred.getStringData(key: "token") == "")
          ? (Shared_Pred.getStringData(key: "tokenAG"))
          : Shared_Pred.getStringData(key: "token");
      var request = http.MultipartRequest('POST', url);
      request.headers.addAll({
        "Authorization": "Bearer $token",
        'Accept': 'application/json',
        "Accept-Language": Shared_Pred.getStringData(key: "lanapp") == "ar"
            ? "ar"
            : "en",
      });

      request.files.add(
        await http.MultipartFile.fromPath('imagePersonal', idCardImage!.path),
      );
      request.files.add(
        await http.MultipartFile.fromPath('imageId', personalImage!.path),
      );

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        Get.snackbar(
          "نجاح",
          "تم إرسال بيانات التوثيق بنجاح",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        idCardImage = null;
        personalImage = null;
        update();
        // 🌟 نجاح كامل!
      } else {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        print("❌ Error from Backend: ${response.statusCode}");
        print("❌ Error Body: ${response.body}");
        Get.snackbar(
          "Warning",
          "${responseData['message'] ?? 'حدث خطأ أثناء إرسال البيانات'}",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
        // 🌟 فشل
      }
    } catch (e) {
      Get.snackbar("مشكلة بالاتصال", "تأكد من اتصالك بالإنترنت");
      // 🌟 فشل
    }
    update();
  }

  Future<void> changePassword(
    String currentPassword,
    String newPassword,
  ) async {
    var url = Uri.parse('$urlForBack/password/change');
    String? token1 =
        (Shared_Pred.getStringData(key: "token") ??
        Shared_Pred.getStringData(key: "tokenAG"));
    try {
      var response = await http.post(
        url,
        headers: {
          "Accept-Language": Shared_Pred.getStringData(key: "lanapp") == "ar"
              ? "ar"
              : "en",
          "Authorization": "Bearer $token1",
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'old_password': currentPassword,
          'new_password': newPassword,
        }),
      );

      if (response.statusCode == 200) {
        Get.snackbar(
          "نجاح",
          "تم تغيير كلمة المرور بنجاح",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        final Map<String, dynamic> data = jsonDecode(response.body);
        Get.snackbar(
          "خطأ",
          data["message"] ?? "حدث خطأ أثناء تغيير كلمة المرور",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar("مشكلة بالاتصال", "تأكد من اتصالك بالإنترنت");
    }
    update();
  }

  Future<void> buyingCart(
    String receive_governorate,
    String receive_office,
  ) async {
    var url = Uri.parse('$urlForBack/Cart/checkout');
    String? token1 =
        (Shared_Pred.getStringData(key: "token") ??
        Shared_Pred.getStringData(key: "tokenAG"));
    try {
      var response = await http.post(
        url,
        headers: {
          "Accept-Language": Shared_Pred.getStringData(key: "lanapp") == "ar"
              ? "ar"
              : "en",
          "Authorization": "Bearer $token1",
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'receive_governorate': receive_governorate,
          'receive_office': receive_office,
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        await viewCart();
        Get.snackbar(
          "نجاح",
          data["message"],
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        final Map<String, dynamic> data = jsonDecode(response.body);
        Get.snackbar(
          "خطأ",
          data["error"],
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar("مشكلة بالاتصال", "تأكد من اتصالك بالإنترنت");
    }
    update();
  }

  Future<void> infoSeller() async {
    isLoadingSellerInfo = true; // 🌟 بدأنا التحميل
    update(); // تحديث الشاشة لتعرض الدائرة

    var url = Uri.parse('$urlForBack/seller/my-stats');
    String? token1 =
        (Shared_Pred.getStringData(key: "token") ??
        Shared_Pred.getStringData(key: "tokenAG"));

    print("🌐 جاري الاتصال بـ: $url");
    print("🔑 التوكن: $token1");

    try {
      var response = await http.get(
        url,
        headers: {
          "Authorization": "Bearer $token1",
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          "Accept-Language": Shared_Pred.getStringData(key: "lanapp") == "ar"
              ? "ar"
              : "en",
        },
      );

      print("📦 حالة السيرفر: ${response.statusCode}");
      print("📄 الرد: ${response.body}");

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        infoSeller1 = [data['data']]; // 🌟 تفادينا مشكلة الـ null
        balanced =
            double.tryParse(data['data']['current_balance'].toString()) ?? 0.0;
      } else {
        final Map<String, dynamic> data = jsonDecode(response.body);
        Get.snackbar(
          "خطأ",
          data["error"] ?? "مشكلة بالسيرفر",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print("❌ خطأ بالاتصال: $e");
      Get.snackbar("مشكلة بالاتصال", "تأكد من اتصالك بالإنترنت");
    } finally {
      isLoadingSellerInfo = false; // 🌟 بكل الأحوال (نجح أو فشل) منوقف التحميل
      update(); // تحديث الشاشة لتختفي الدائرة
    }
  }

  // Future<void> unread() async {
  //   // 🌟 بدأنا التحميل
  //   // تحديث الشاشة لتعرض الدائرة

  //   var url = Uri.parse('$urlForBack/notifications/unread-count');
  //   String? token1 =
  //       (Shared_Pred.getStringData(key: "token") ??
  //       Shared_Pred.getStringData(key: "tokenAG"));

  //   print("🌐 جاري الاتصال بـ: $url");
  //   print("🔑 التوكن: $token1");

  //   try {
  //     var response = await http.get(
  //       url,
  //       headers: {
  //         "Authorization": "Bearer $token1",
  //         'Accept': 'application/json',
  //         'Content-Type': 'application/json',
  //         "Accept-Language": Shared_Pred.getStringData(key: "lanapp") == "ar"
  //             ? "ar"
  //             : "en",
  //       },
  //     );

  //     print("📦 حالة السيرفر: ${response.statusCode}");
  //     print("📄 الرد: ${response.body}");
  //     print("988888888888889999999999999999999999999999999999999999999999");
  //     if (response.statusCode == 200) {
  //       print("*****************************************");
  //       final Map<String, dynamic> data = jsonDecode(response.body);
  //       unreadCount = data['unread_count'];
  //       print("unreadCount: $unreadCount");
  //       print(
  //         "988888888888889999999999999999999999999999999999999999999999",
  //       ); // 🌟 تفادينا مشكلة الـ null
  //     } else {
  //       final Map<String, dynamic> data = jsonDecode(response.body);
  //       Get.snackbar(
  //         "خطأ",
  //         data["error"] ?? "مشكلة بالسيرفر",
  //         backgroundColor: Colors.redAccent,
  //         colorText: Colors.white,
  //       );
  //     }
  //   } catch (e) {
  //     print("❌ خطأ بالاتصال: $e");
  //     Get.snackbar("مشكلة بالاتصال", "تأكد من اتصالك بالإنترنت");
  //   } finally {
  //     isLoadingSellerInfo = false; // 🌟 بكل الأحوال (نجح أو فشل) منوقف التحميل
  //     update(); // تحديث الشاشة لتختفي الدائرة
  //   }
  // }

  Future<void> makeItRead() async {
    // 🌟 السحر هون: نصفّر العداد فوراً بالواجهة لحتى تختفي النقطة الحمراء بدون أي تأخير
    Get.find<NotificationController>().unreadCount.value = 0;

    var url = Uri.parse('$urlForBack/notifications/mark-as-read');
    String? token1 =
        (Shared_Pred.getStringData(key: "token") ??
        Shared_Pred.getStringData(key: "tokenAG"));

    try {
      var response = await http.post(
        url,
        headers: {
          "Authorization": "Bearer $token1",
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          "Accept-Language": Shared_Pred.getStringData(key: "lanapp") == "ar"
              ? "ar"
              : "en",
        },
      );

      if (response.statusCode == 200) {
        await con.initWebSocket();
        // تمت القراءة بنجاح بالسيرفر
        print("✅ تمت قراءة الإشعارات بالسيرفر");
      } else {
        final Map<String, dynamic> data = jsonDecode(response.body);
        Get.snackbar(
          "خطأ",
          data["error"] ?? "مشكلة بالسيرفر",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print("❌ خطأ بالاتصال: $e");
    }
    // شلنا الـ update() لأنها ما بتلزم مع الـ Obx
  }

  Future<void> acceptOffer(String offerId) async {
    print("9999999999999999999999999999999999999999999");
    print("🌟 offerId: $offerId");

    var url = Uri.parse('$urlForBack/offers/$offerId/accept');
    String? token1 =
        (Shared_Pred.getStringData(key: "token") ??
        Shared_Pred.getStringData(key: "tokenAG"));

    try {
      var response = await http.patch(
        url,
        headers: {
          "Authorization": "Bearer $token1",
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          "Accept-Language": Shared_Pred.getStringData(key: "lanapp") == "ar"
              ? "ar"
              : "en",
        },
      );

      if (response.statusCode == 200) {
        // 👈 1. نجلب كونترولر الإشعارات للوصول للقائمة
        final notifCtrl = Get.find<NotificationController>();

        // 👈 2. نستخدم الأقواس المربعة [''] لأن الداتا هي Map
        final index = notifCtrl.notificationsList.indexWhere(
          (n) => n['transaction_id'] == offerId,
        );

        if (index != -1) {
          // 👈 3. نعدل الحالة ونعمل ريفريش للقائمة
          notifCtrl.notificationsList[index]['offer_status'] = 'accepted';
          notifCtrl.notificationsList.refresh();
        }

        print("✅ تم قبول العرض وتحديث الواجهة");
        // await notifCtrl.initWebSocket(); // استخدمنا notifCtrl بدلاً من con هنا
      } else {
        final Map<String, dynamic> data = jsonDecode(response.body);
        Get.snackbar(
          "خطأ",
          data["message"] ?? "مشكلة بالسيرفر",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print("❌ خطأ بالاتصال: $e");
    }
  }

  Future<void> cancelOffer(String offerId) async {
    print("9999999999999999999999999999999999999999999");
    print("🌟 offerId: $offerId");

    var url = Uri.parse('$urlForBack/offers/$offerId/reject');
    String? token1 =
        (Shared_Pred.getStringData(key: "token") ??
        Shared_Pred.getStringData(key: "tokenAG"));

    try {
      var response = await http.patch(
        url,
        headers: {
          "Authorization": "Bearer $token1",
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          "Accept-Language": Shared_Pred.getStringData(key: "lanapp") == "ar"
              ? "ar"
              : "en",
        },
      );

      if (response.statusCode == 200) {
        // 👈 1. نجلب كونترولر الإشعارات للوصول للقائمة
        final notifCtrl = Get.find<NotificationController>();

        // 👈 2. نستخدم الأقواس المربعة [''] لأن الداتا هي Map
        final index = notifCtrl.notificationsList.indexWhere(
          (n) => n['transaction_id'] == offerId,
        );

        if (index != -1) {
          // 👈 3. نعدل الحالة ونعمل ريفريش للقائمة
          notifCtrl.notificationsList[index]['offer_status'] = 'rejected';
          notifCtrl.notificationsList.refresh();
        }

        print("✅ تم قبول العرض وتحديث الواجهة");
        // await notifCtrl.initWebSocket(); // استخدمنا notifCtrl بدلاً من con هنا
      } else {
        final Map<String, dynamic> data = jsonDecode(response.body);
        Get.snackbar(
          "خطأ",
          data["message"] ?? "مشكلة بالسيرفر",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print("❌ خطأ بالاتصال: $e");
    }
  }

  Future<void> rating(int id, double rating) async {
    String? token1 =
        (Shared_Pred.getStringData(key: "token") ??
        Shared_Pred.getStringData(key: "tokenAG"));

    var url = Uri.parse('$urlForBack/seller/$id/rate');
    try {
      var response = await http.post(
        url,
        headers: {
          "Authorization": "Bearer $token1",
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          "Accept-Language": Shared_Pred.getStringData(key: "lanapp") == "ar"
              ? "ar"
              : "en",
        },
        body: jsonEncode({'score': rating}),
      );
      final Map<String, dynamic> data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        Get.snackbar(
          "نجاح",
          data["message"] ?? "تم إرسال التقييم",
          backgroundColor: const Color.fromARGB(255, 21, 166, 59),
          colorText: Colors.white,
        );
        // تمت القراءة بنجاح بالسيرفر
        print("✅ تمت قراءة الإشعارات بالسيرفر");
      } else {
        Get.snackbar(
          "خطأ",
          data["message"] ?? "مشكلة بالسيرفر",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print("❌ خطأ بالاتصال: $e");
    }
  }

  Future<void> chargeAccount(double amount) async {
    String? token1 =
        (Shared_Pred.getStringData(key: "token") ??
        Shared_Pred.getStringData(key: "tokenAG"));
    var res = Uri.parse('$urlForBack/user/charge');
    try {
      var response = await http.post(
        res,
        headers: {
          "Authorization": "Bearer $token1",
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({'amount': amount}),
      );
      if (response.statusCode == 200) {
        await infoSeller();
        print(response.statusCode);
        final Map<String, dynamic> data = jsonDecode(response.body);
        Get.snackbar(
          "نجاح",
          data["message"] ?? "تم شحن الحساب بنجاح",
          backgroundColor: const Color.fromARGB(255, 21, 166, 59),
          colorText: Colors.white,
        );
      } else {
        print(response.statusCode);
        final Map<String, dynamic> data = jsonDecode(response.body);
        Get.snackbar(
          "خطأ",
          data["message"] ?? "مشكلة بالسيرفر",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print("❌ خطأ بالاتصال: $e");
    }
  }

  Future<void> Repricing(double price, String type, int productId) async {
    String? token1 =
        (Shared_Pred.getStringData(key: "token") ??
        Shared_Pred.getStringData(key: "tokenAG"));
    var res = Uri.parse('$urlForBack/offers/send');
    try {
      print(" $price" + " $type" + " $productId");
      var response = await http.post(
        res,
        headers: {
          "Authorization": "Bearer $token1",
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'product_id': productId,
          'proposed_price': price,
          'type': type,
        }),
      );
      if (response.statusCode == 201) {
        await infoSeller();
        print(response.statusCode);
        final Map<String, dynamic> data = jsonDecode(response.body);
        Get.snackbar(
          "نجاح",
          data["message${12}"] ?? "تم شحن الحساب بنجاح",
          backgroundColor: const Color.fromARGB(255, 21, 166, 59),
          colorText: Colors.white,
        );
      } else {
        print(response.statusCode);
        final Map<String, dynamic> data = jsonDecode(response.body);
        Get.snackbar(
          "خطأ",
          data["message"] ?? "مشكلة بالسيرفر",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print("❌ خطأ بالاتصال: $e");
    }
  }
}
