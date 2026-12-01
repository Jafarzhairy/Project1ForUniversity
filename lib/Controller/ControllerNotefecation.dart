import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:dart_pusher_channels/dart_pusher_channels.dart';

import 'package:ouron/view/Shared_Pref.dart';
import 'package:ouron/Components/URLFromBackEnd.dart';
import 'package:ouron/Controller/OrdersController.dart'; // 🌟 تأكد من استدعاء كونترولر الطلبات

class NotificationController extends GetxController {
  String baseUrl = urlForBack;
  int helperpage = 0;
  RxList<dynamic> notificationsList = <dynamic>[].obs;
  RxBool isInitialLoading = true.obs;
  RxBool isLoadMore = false.obs;

  RxInt unreadCount = 0.obs;
  var newNotification = {};
  int currentPage = 1;
  int lastPage = 1;

  ScrollController scrollController = ScrollController();
  PusherChannelsClient? pusherClient;

  @override
  void onInit() {
    super.onInit();
    startNotificationFlow();

    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        loadMore();
      }
    });
  }

  Future<void> startNotificationFlow() async {
    await fetchUnreadCount();
    await fetchNotifications(1);
    await initWebSocket();
  }

  Future<void> fetchUnreadCount() async {
    try {
      var url = Uri.parse('$baseUrl/notifications/unread-count');
      String? token1 =
          (Shared_Pred.getStringData(key: "token") ??
          Shared_Pred.getStringData(key: "tokenAG"));

      var response = await http.get(
        url,
        headers: {
          "Authorization": "Bearer $token1",
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        unreadCount.value = data['unread_count'] ?? 0;
      }
    } catch (e) {
      print("❌ خطأ بجلب عدد الإشعارات: $e");
    }
  }

  // 🌟 خلينا الدالة تستقبل الـ id تبع الإشعار كمتغير
  Future<void> deleteNotification(String notificationId) async {
    try {
      String? token =
          (Shared_Pred.getStringData(key: "token") == null ||
              Shared_Pred.getStringData(key: "token") == "")
          ? (Shared_Pred.getStringData(key: "tokenAG"))
          : Shared_Pred.getStringData(key: "token");

      // 🌟 استخدمنا الـ notificationId اللي إجا من الواجهة
      var url = Uri.parse('$baseUrl/notifications/$notificationId');
      print(url);

      var response = await http.delete(
        url,
        headers: {
          "Authorization": "Bearer $token",
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        Get.snackbar(
          "Success",
          "تم حذف الإشعار بنجاح",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        // 🌟 التعديل هنا: البحث عن الإشعار بالـ ID اللي مررناه وحذفه من القائمة
       // 🌟 حولنا الطرفين لـ String مشان ما يصير عدم تطابق (Type Mismatch)
        final index = notificationsList.indexWhere(
          (n) => n['id'].toString() == notificationId.toString(),
        );

        if (index != -1) {
          notificationsList.removeAt(index); // حذف الإشعار من المصفوفة
          notificationsList.refresh(); // تحديث الواجهة (GetX)
        }
        print("✅ تم حذف الإشعار بنجاح من السيرفر والواجهة");
      } else {
        print("Error Deleting ID: $notificationId");
        print(response.statusCode);
        final Map<String, dynamic> data = jsonDecode(response.body);
        Get.snackbar(
          "خطأ",
          data["error"] ?? data["message"] ?? "مشكلة بالسيرفر",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print("❌ خطأ بحذف الإشعار: $e");
    }
  }

  Future<void> fetchNotifications(int page) async {
    try {
      helperpage = page;
      if (page == 1)
        isInitialLoading.value = true;
      else
        isLoadMore.value = true;

      String? token = Shared_Pred.getStringData(key: "token");
      var url = Uri.parse('$baseUrl/notifications?page=$page');

      var response = await http.get(
        url,
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
          "Accept-Language": Shared_Pred.getStringData(key: "lanapp") == "ar"
              ? "ar"
              : "en",
        },
      );

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);

        if (page == 1) {
          notificationsList.assignAll(jsonResponse['data']);
        } else {
          notificationsList.addAll(jsonResponse['data']);
        }

        currentPage = jsonResponse['pagination']['current_page'];
        lastPage = jsonResponse['pagination']['last_page'];
      }
    } catch (e) {
      print("خطأ بجلب الإشعارات: $e");
    } finally {
      isInitialLoading.value = false;
      isLoadMore.value = false;
      update();
    }
    update();
  }

  void loadMore() {
    if (!isLoadMore.value && currentPage < lastPage) {
      fetchNotifications(currentPage + 1);
    }
  }

  // 2️⃣ البث اللحظي عبر Reverb
  Future<void> initWebSocket() async {
    try {
      String? token = Shared_Pred.getStringData(key: "token");
      int? userId = int.tryParse(
        Shared_Pred.getStringData(key: "user_id").toString(),
      );

      print(
        "🔍 [WebSocket] جاري الاتصال... UserId: $userId | Token: ${token?.substring(0, 10)}...",
      );

      final options = PusherChannelsOptions.fromHost(
        scheme: 'ws',
        host: '192.168.1.110', // 👈 الـ IP المزبوط
        port: 8080,
        key: 'oy6nnhqsemcnyrnk6mkb',
      );

      pusherClient = PusherChannelsClient.websocket(
        options: options,
        connectionErrorHandler: (error, trace, refresh) {
          print('❌ [WebSocket] Connection error: $error');
        },
      );

      await pusherClient!.connect();
      print("✅ [WebSocket] تم الاتصال بسيرفر Reverb بنجاح 🚀");

      final channelName = 'private-App.Models.User.$userId';
      print("📡 [WebSocket] محاولة الاشتراك بالقناة: $channelName");

      final privateChannel = pusherClient!.privateChannel(
        channelName,
        authorizationDelegate:
            EndpointAuthorizableChannelTokenAuthorizationDelegate.forPrivateChannel(
              authorizationEndpoint: Uri.parse('$baseUrl/broadcasting/auth'),
              headers: {
                'Authorization': 'Bearer $token',
                'Accept': 'application/json',
              },
            ),
      );

      privateChannel.subscribe();

      privateChannel.bind('pusher:subscription_succeeded').listen((event) {
        print(
          "🟢 [WebSocket] السيرفر وافق! نحن الآن نتنصت بنجاح على القناة الخاصة.",
        );
      });

      privateChannel.bind('pusher:subscription_error').listen((event) {
        print("🔴 [WebSocket] السيرفر رفض الاشتراك! الرد: ${event.data}");
      });

      // 🌟 [الاستماع 1] للإشعارات العامة
      privateChannel
          .bind(
            'Illuminate\\Notifications\\Events\\BroadcastNotificationCreated',
          )
          .listen((event) {
            print("🔥 [WebSocket] وصل إشعار جديييييييد! الداتا: ${event.data}");
            if (event.data != null) {
              var eventData = event.data;
              var data = (eventData is String)
                  ? jsonDecode(eventData)
                  : eventData;

              newNotification = {
                'title': data['title'] ?? 'New Notification',
                'body': data['body'] ?? '',
                'type': data['type'] ?? 'general',
                'is_read': false,
                'created_at': 'Just now',
                'transaction_id': data['transaction_id'],
                'offer_status': 'pending',
                'id': data['id'],
              };

              notificationsList.insert(0, newNotification);
              unreadCount.value += 1;
            }
          });

      // 🌟🌟 [الاستماع 2] لحالة الطلبات (السحر الجديد هنا) 🌟🌟
      privateChannel.bind("transfer.updated").listen((event) {
        print("🔔🔔🔔 وصل إشعار حالة الطلب من السوكيت الرئيسي: ${event.data}");

        // هل واجهة الطلبات مفتوحة حالياً؟ إذا إي، ابعتلها الداتا تتحدث!
        if (Get.isRegistered<OrdersController>()) {
          Get.find<OrdersController>().updateOrderFromSocket(event.data);
        } else {
          print(
            "⚠️ واجهة الطلبات مغلقة حالياً، لن يتم التحديث المباشر للشاشة.",
          );
        }
      });
    } catch (e) {
      print("❌ خطأ بويب سوكيت الإشعارات: $e");
    }
  }

  @override
  void onClose() {
    scrollController.dispose();
    pusherClient?.disconnect();
    super.onClose();
  }

  Future<void> makeItRead() async {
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
  }
}
