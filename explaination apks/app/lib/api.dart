// [লাইন ১] কাজ: JSON টেক্সটকে ডার্ট Map/List-এ রূপান্তর (jsonDecode) ও ডার্ট অবজেক্টকে JSON বানানোর (jsonEncode) লাইব্রেরি আনে।
// [লাইন ১] কাজ: JSON টেক্সটকে ডার্ট Map/List-এ রূপান্তর (jsonDecode) ও ডার্ট অবজেক্টকে JSON বানানোর (jsonEncode) লাইব্রেরি আনে।
import 'dart:convert';
// [লাইন ২] কাজ: সার্ভারে HTTP রিকোয়েস্ট (GET, POST, PUT, DELETE) পাঠানোর 'http' প্যাকেজ ইমপোর্ট করে।
// [লাইন ২] কাজ: সার্ভারে HTTP রিকোয়েস্ট (GET, POST, PUT, DELETE) পাঠানোর 'http' প্যাকেজ ইমপোর্ট করে।
import 'package:http/http.dart' as http;
// [লাইন ৩] কাজ: ফোনের লোকাল স্টোরেজে ছোট ডেটা (Server URL) সেভ করার প্যাকেজ ইমপোর্ট করে।
// [লাইন ৩] কাজ: ফোনের লোকাল স্টোরেজে ছোট ডেটা (Server URL) সেভ করার প্যাকেজ ইমপোর্ট করে।
import 'package:shared_preferences/shared_preferences.dart';

// [লাইন ৫] কাজ: পুরো অ্যাপের সব ব্যাকএন্ড API কল, লগ-ইন টোকেন ও ইউজার সেশন এক জায়গায় পরিচালনা করার ক্লাস।
// [লাইন ৫] কাজ: পুরো অ্যাপের সব ব্যাকএন্ড API কল, লগ-ইন টোকেন ও ইউজার সেশন এক জায়গায় পরিচালনা করার ক্লাস।
class Api {
  // [লাইন ৬] কাজ: ডিফল্ট ব্যাকএন্ড সার্ভার URL সেট করে ('127.0.0.1:3000' হলো USB adb reverse-এর জন্য)।
  // শব্দ: static = অবজেক্ট না বানিয়েই Api.baseUrl দিয়ে ব্যবহার করা যায়।
  // না লিখলে: অ্যাপ কোথায় রিকোয়েস্ট পাঠাবে তা জানবে না।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: এখানে Wi-Fi IP দিলে USB ক্যাবল ছাড়াই সরাসরি Wi-Fi-তে কানেক্ট হবে!
  // [লাইন ৬] কাজ: ডিফল্ট ব্যাকএন্ড সার্ভার URL সেট করে ('127.0.0.1:3000' হলো USB adb reverse-এর জন্য)।
  // শব্দ: static = অবজেক্ট না বানিয়েই Api.baseUrl দিয়ে ব্যবহার করা যায়।
  // না লিখলে: অ্যাপ কোথায় রিকোয়েস্ট পাঠাবে তা জানবে না।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: এখানে Wi-Fi IP দিলে USB ক্যাবল ছাড়াই সরাসরি Wi-Fi-তে কানেক্ট হবে!
  static String baseUrl = 'http://127.0.0.1:3000';

  // [লাইন ৭] কাজ: লগ-ইনের পর সার্ভার থেকে পাওয়া সেশন টোকেন মেমোরিতে রাখে (লগ-আউট পর্যন্ত)।

  // [লাইন ৭] কাজ: লগ-ইনের পর সার্ভার থেকে পাওয়া সেশন টোকেন মেমোরিতে রাখে (লগ-আউট পর্যন্ত)।
  static String? token;

  // [লাইন ৮] কাজ: লগ-ইন করা ইউজারের তথ্য (id, name, role, hall_id, hall_name, admin_type) মেমোরিতে রাখে।

  // [লাইন ৮] কাজ: লগ-ইন করা ইউজারের তথ্য (id, name, role, hall_id, hall_name, admin_type) মেমোরিতে রাখে।
  static Map<String, dynamic>? user;

  // [লাইন ১০] কাজ: লগ-ইন করা অ্যাডমিন 'administrative' ক্যাটাগরির কি না তা যাচাই করার শর্টকাট গেটার।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: এটি সবসময় true করলে Serving স্টাফ-ও Menu/History ট্যাব দেখতে পাবে (সার্ভার তখনো আটকাবে)।
  // [লাইন ১০] কাজ: লগ-ইন করা অ্যাডমিন 'administrative' ক্যাটাগরির কি না তা যাচাই করার শর্টকাট গেটার।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: এটি সবসময় true করলে Serving স্টাফ-ও Menu/History ট্যাব দেখতে পাবে (সার্ভার তখনো আটকাবে)।
  static bool get isAdministrative => user?['admin_type'] == 'administrative';

  // [লাইন ১২] কাজ: ফোনের SharedPreferences থেকে আগে সেভ করা সার্ভার URL পড়ে Api.baseUrl-এ বসায়।
  // [লাইন ১২] কাজ: ফোনের SharedPreferences থেকে আগে সেভ করা সার্ভার URL পড়ে Api.baseUrl-এ বসায়।
  static Future<void> loadServer() async {
    final p = await SharedPreferences.getInstance();
    baseUrl = p.getString('server') ?? baseUrl;
  }

  // [লাইন ১৭] কাজ: নতুন সার্ভার URL পরিষ্কার করে (স্পেস ও শেষের '/' কেটে) মেমোরি ও স্টোরেজে সেভ করে।
  // [লাইন ১৭] কাজ: নতুন সার্ভার URL পরিষ্কার করে (স্পেস ও শেষের '/' কেটে) মেমোরি ও স্টোরেজে সেভ করে।
  static Future<void> saveServer(String url) async {
    baseUrl = url.trim().replaceAll(RegExp(r'/+$'), '');
    final p = await SharedPreferences.getInstance();
    await p.setString('server', baseUrl);
  }

  // [লাইন ২৩] কাজ: যেকোনো HTTP API কল পাঠানোর মূল হেল্পার মেথড।
  // শব্দ: method = 'GET'/'POST'; path = '/menu'; [body] = অপশনাল JSON ডেটা।
  // না লিখলে: প্রতিটি স্ক্রিনে আলাদা করে হেডার, টাইমআউট, JSON ডিকোড ও এরর হ্যান্ডলিং লিখতে হতো।
  // শব্দ না লিখলে: [] না দিলে GET কলে ফাঁকা {} পাঠাতে হতো।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: সব স্ক্রিনের সার্ভার যোগাযোগ এখান থেকেই চলে।
  // [লাইন ২৩] কাজ: যেকোনো HTTP API কল পাঠানোর মূল হেল্পার মেথড।
  // শব্দ: method = 'GET'/'POST'; path = '/menu'; [body] = অপশনাল JSON ডেটা।
  // না লিখলে: প্রতিটি স্ক্রিনে আলাদা করে হেডার, টাইমআউট, JSON ডিকোড ও এরর হ্যান্ডলিং লিখতে হতো।
  // শব্দ না লিখলে: [] না দিলে GET কলে ফাঁকা {} পাঠাতে হতো।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: সব স্ক্রিনের সার্ভার যোগাযোগ এখান থেকেই চলে।
  static Future<dynamic> call(String method, String path, [Map<String, dynamic>? body]) async {
    // [লাইন ২৪] কাজ: baseUrl আর এন্ডপয়েন্ট পাথ জোড়া লাগিয়ে পূর্ণ Uri অবজেক্ট বানায়।
    // [লাইন ২৪] কাজ: baseUrl আর এন্ডপয়েন্ট পাথ জোড়া লাগিয়ে পূর্ণ Uri অবজেক্ট বানায়।
    final uri = Uri.parse('$baseUrl$path');
    // [লাইন ২৫] কাজ: JSON পাঠানোর হেডার এবং লগ-ইন করা থাকলে 'Authorization: Bearer <token>' হেডার সেট করে।
    // শব্দ না লিখলে: 'Bearer ' না দিলে সার্ভার টোকেন যাচাই করতে পারবে না!
    // [লাইন ২৫] কাজ: JSON পাঠানোর হেডার এবং লগ-ইন করা থাকলে 'Authorization: Bearer <token>' হেডার সেট করে।
    // শব্দ না লিখলে: 'Bearer ' না দিলে সার্ভার টোকেন যাচাই করতে পারবে না!
    final headers = {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
    http.Response r;
    // [লাইন ৩০] কাজ: নেটওয়ার্ক সমস্যা বা টাইমআউট ধরার জন্য try-catch ব্লক ব্যবহার করে।
    // [লাইন ৩০] কাজ: নেটওয়ার্ক সমস্যা বা টাইমআউট ধরার জন্য try-catch ব্লক ব্যবহার করে।
    try {
      // [লাইন ৩১] কাজ: রিকোয়েস্ট তৈরি করে এবং ক্যাসকেড ('..') দিয়ে হেডার যোগ করে।
      // [লাইন ৩১] কাজ: রিকোয়েস্ট তৈরি করে এবং ক্যাসকেড ('..') দিয়ে হেডার যোগ করে।
      final req = http.Request(method, uri)..headers.addAll(headers);
      // [লাইন ৩২] কাজ: বডি থাকলে ডার্ট Map-কে JSON টেক্সটে রূপান্তর করে পাঠায়।
      // [লাইন ৩২] কাজ: বডি থাকলে ডার্ট Map-কে JSON টেক্সটে রূপান্তর করে পাঠায়।
      if (body != null) req.body = jsonEncode(body);
      // [লাইন ৩৩] কাজ: রিকোয়েস্ট পাঠায় ও সর্বোচ্চ ১৫ সেকেন্ড অপেক্ষা করে (জিমেইল OTP পাঠাতে সময় লাগে)।
      // পরিবর্তন করলে স্ক্রিনে কী হবে: seconds: 2 দিলে OTP পাঠানোর আগেই 'Cannot reach server' এরর দেখাবে।
      // [লাইন ৩৩] কাজ: রিকোয়েস্ট পাঠায় ও সর্বোচ্চ ১৫ সেকেন্ড অপেক্ষা করে (জিমেইল OTP পাঠাতে সময় লাগে)।
      // পরিবর্তন করলে স্ক্রিনে কী হবে: seconds: 2 দিলে OTP পাঠানোর আগেই 'Cannot reach server' এরর দেখাবে।
      r = await http.Response.fromStream(await req.send().timeout(const Duration(seconds: 15)));
    } catch (_) {
      // [লাইন ৩৫] কাজ: নেটওয়ার্ক না পেলে ইউজার-বান্ধব এরর মেসেজ থ্রো করে যা টোস্টে দেখায়।
      // [লাইন ৩৫] কাজ: নেটওয়ার্ক না পেলে ইউজার-বান্ধব এরর মেসেজ থ্রো করে যা টোস্টে দেখায়।
      throw 'Cannot reach server';
    }
    // [লাইন ৩৭] কাজ: সার্ভারের JSON উত্তরকে ডার্ট Map বা List-এ রূপান্তর করে।
    // [লাইন ৩৭] কাজ: সার্ভারের JSON উত্তরকে ডার্ট Map বা List-এ রূপান্তর করে।
    final data = jsonDecode(r.body);
    // [লাইন ৩৮] কাজ: স্ট্যাটাস ৪০০+ (এরর) হলে সার্ভারের এরর টেক্সট থ্রো করে যাতে স্ক্রিনের নিচে সঠিক কারণ দেখায়।
    // [লাইন ৩৮] কাজ: স্ট্যাটাস ৪০০+ (এরর) হলে সার্ভারের এরর টেক্সট থ্রো করে যাতে স্ক্রিনের নিচে সঠিক কারণ দেখায়।
    if (r.statusCode >= 400) throw (data is Map ? data['error'] : null) ?? 'Error ${r.statusCode}';
    // [লাইন ৩৯] কাজ: সফল হলে পার্স করা ডেটা রিটার্ন করে।
    // [লাইন ৩৯] কাজ: সফল হলে পার্স করা ডেটা রিটার্ন করে।
    return data;
  }

  // [লাইন ৪২] কাজ: নতুন অ্যাকাউন্ট খোলার আগে ইমেইলে ৬-অঙ্কের রেজিস্ট্রেশন OTP পাঠায়।
  // [লাইন ৪২] কাজ: নতুন অ্যাকাউন্ট খোলার আগে ইমেইলে ৬-অঙ্কের রেজিস্ট্রেশন OTP পাঠায়।
  static Future<Map<String, dynamic>> sendOtp(String email, String role) async =>
      Map<String, dynamic>.from(await call('POST', '/auth/send-otp', {'email': email, 'role': role}));

  // [লাইন ৪৫] কাজ: পাসওয়ার্ড ভুলে গেলে ইমেইলে ৬-অঙ্কের রিসেট OTP পাঠায়।
  // [লাইন ৪৫] কাজ: পাসওয়ার্ড ভুলে গেলে ইমেইলে ৬-অঙ্কের রিসেট OTP পাঠায়।
  static Future<Map<String, dynamic>> forgotOtp(String email, String role) async =>
      Map<String, dynamic>.from(await call('POST', '/auth/forgot-otp', {'email': email, 'role': role}));

  // [লাইন ৪৮] কাজ: OTP ও নতুন পাসওয়ার্ড পাঠিয়ে পাসওয়ার্ড রিসেট করে।
  // [লাইন ৪৮] কাজ: OTP ও নতুন পাসওয়ার্ড পাঠিয়ে পাসওয়ার্ড রিসেট করে।
  static Future<void> resetPassword(String email, String otp, String pw, String role) async {
    await call('POST', '/auth/reset-password', {'email': email, 'otp': otp, 'password': pw, 'role': role});
  }

  // [লাইন ৫২] কাজ: রেজিস্ট্রেশন ড্রপডাউনের জন্য ৬টি হলের তালিকা আনে।
  // [লাইন ৫২] কাজ: রেজিস্ট্রেশন ড্রপডাউনের জন্য ৬টি হলের তালিকা আনে।
  static Future<List> halls() async => await call('GET', '/halls');

  // [লাইন ৫৪] কাজ: লগ-ইন (name == null) অথবা রেজিস্টার (name != null) করে এবং টোকেন ও ইউজার সেভ করে।
  // [লাইন ৫৪] কাজ: লগ-ইন (name == null) অথবা রেজিস্টার (name != null) করে এবং টোকেন ও ইউজার সেভ করে।
  static Future<void> login(String email, String pw, String role,
      {String? name, String? otp, int? hallId, String? adminType}) async {
    final d = name == null
        ? await call('POST', '/auth/login', {'email': email, 'password': pw, 'role': role})
        : await call('POST', '/auth/register', {
            'email': email, 'password': pw, 'name': name, 'otp': otp, 'role': role,
            // [লাইন ৬০] কাজ: adminType null না হলেই 'admin_type' কী পাঠায় (?adminType হলো null-aware ম্যাপ এন্ট্রি)।
            // [লাইন ৬০] কাজ: adminType null না হলেই 'admin_type' কী পাঠায় (?adminType হলো null-aware ম্যাপ এন্ট্রি)।
            'hall_id': hallId, 'admin_type': ?adminType,
          });
    // [লাইন ৬২] কাজ: সার্ভার থেকে পাওয়া সেশন টোকেন ও ইউজার তথ্য মেমোরিতে সেভ করে।
    // [লাইন ৬২] কাজ: সার্ভার থেকে পাওয়া সেশন টোকেন ও ইউজার তথ্য মেমোরিতে সেভ করে।
    token = d['token'];
    user = d['user'];
  }

  // [লাইন ৬৬] কাজ: লগ-আউট করলে মেমোরি থেকে টোকেন ও ইউজার মুছে দেয়।
  // [লাইন ৬৬] কাজ: লগ-আউট করলে মেমোরি থেকে টোকেন ও ইউজার মুছে দেয়।
  static void logout() {
    token = null;
    user = null;
  }
}
