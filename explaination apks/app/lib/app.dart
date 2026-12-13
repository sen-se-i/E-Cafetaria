// কাজ: টাইমার ও অ্যাসিঙ্ক্রোনাস কাজের (যেমন Timer) লাইব্রেরি ইমপোর্ট করে। | শব্দ: import (ফাইল/প্যাকেজ যুক্ত করা), 'dart:async' (ডার্টের বিল্ট-ইন অ্যাসিঙ্ক ও টাইমার লাইব্রেরি)। | না লিখলে: Poller-এ ব্যবহৃত Timer ক্লাস চেনা যাবে না এবং কম্পাইল এরর দেবে। | পরিবর্তন: লাইব্রেরি সরালে অটো-রিফ্রেশ পোলিং ফিচার কাজ করবে না।
import 'dart:async';
// কাজ: ফ্লাটারের Material ডিজাইন উইজেট (Scaffold, AppBar, FilledButton, Card ইত্যাদি) ইমপোর্ট করে। | শব্দ: package:flutter/material.dart (ফ্লাটারের প্রধান UI প্যাকেজ)। | না লিখলে: সব UI ক্লাসে এরর হবে। | পরিবর্তন: এই প্যাকেজ ছাড়া অ্যাপের স্ক্রিন তৈরি করা সম্ভব নয়।
import 'package:flutter/material.dart';
// কাজ: ক্যামেরা দিয়ে QR কোড স্ক্যান করার প্যাকেজ ইমপোর্ট করে। | শব্দ: mobile_scanner (ক্যামেরা বারকোড/QR স্ক্যানার প্যাকেজ)। | না লিখলে: ScanPage-এর MobileScanner উইজেট চেনা যাবে না। | পরিবর্তন: অ্যাডমিন QR স্ক্যান করে অর্ডার ভেরিফাই করতে পারবে না।
import 'package:mobile_scanner/mobile_scanner.dart';
// কাজ: টেক্সট থেকে QR কোড ছবি আঁকার প্যাকেজ ইমপোর্ট করে। | শব্দ: qr_flutter (QR ইমেজ জেনারেটর প্যাকেজ)। | না লিখলে: MyOrdersTab-এর QrImageView কাজ করবে না। | পরিবর্তন: স্টুডেন্ট স্ক্রিনে QR কোড দেখা যাবে না।
import 'package:qr_flutter/qr_flutter.dart';
// কাজ: ব্যাকএন্ড সার্ভারের সাথে যোগাযোগের Api ক্লাস ইমপোর্ট করে। | শব্দ: 'api.dart' (একই ফোল্ডারের API হেল্পার ফাইল)। | না লিখলে: Api.login, Api.call ইত্যাদি পাওয়া যাবে না। | পরিবর্তন: লগইন, মেনু লোড বা অর্ডার করা যাবে না।
import 'api.dart';

// কাজ: বিল্ডের সময় দেওয়া APP_ROLE কনস্ট্যান্ট পড়ে নির্ধারণ করে অ্যাপটি স্টুডেন্ট নাকি অ্যাডমিনের। | শব্দ: const (স্থির মান), String.fromEnvironment (কম্পাইল ফ্ল্যাগ পড়া), defaultValue: 'student' (কিছু না দিলে ডিফল্ট স্টুডেন্ট)। | না লিখলে: অ্যাপের রোল আলাদা করা যাবে না। | পরিবর্তন: defaultValue 'admin' করলে সাধারণ রান করালেই সরাসরি অ্যাডমিন অ্যাপ খুলবে।
const appRole = String.fromEnvironment('APP_ROLE', defaultValue: 'student');

// কাজ: অ্যাপ শুরু করার মূল হেল্পার ফাংশন; বাইন্ডিং রেডি করে, সার্ভার URL লোড করে এবং UI চালু করে। | শব্দ: Future<void> (অ্যাসিঙ্ক ফাংশন), async (ভেতরে await ব্যবহারযোগ্য)। | না লিখলে: এই লেগ্যাসি এন্ট্রি পয়েন্ট থেকে অ্যাপ চালু করা যাবে না। | পরিবর্তন: ফাংশনটি না চালালে স্ক্রিনই আসবে না।
Future<void> appMain() async {
  // কাজ: ফ্লাটার ইঞ্জিন ও প্ল্যাটফর্ম চ্যানেল (SharedPreferences ইত্যাদির জন্য) আগে রেডি করে। | শব্দ: WidgetsFlutterBinding.ensureInitialized()। | না লিখলে: runApp-এর আগে Api.loadServer() রান করলে এরর হতে পারে। | পরিবর্তন: অ্যাপ শুরুতেই ক্র্যাশ করতে পারে।
  WidgetsFlutterBinding.ensureInitialized();
  // কাজ: ফোনে সেভ করা সার্ভার URL মেমোরিতে লোড হওয়া পর্যন্ত অপেক্ষা করে। | শব্দ: await (অপেক্ষা), Api.loadServer()। | না লিখলে: সেভ করা সার্ভার ঠিকানা পাওয়া যাবে না। | পরিবর্তন: কাস্টম সার্ভার URL ব্যবহার করা যাবে না।
  await Api.loadServer();
  // কাজ: ECafetariaApp রুট উইজেটটি ফোনের স্ক্রিনে রেন্ডার শুরু করে। | শব্দ: runApp (UI চালু), const (অপরিবর্তনীয়)। | না লিখলে: স্ক্রিনে কিছু দেখাবে না। | পরিবর্তন: অন্য উইজেট দিলে স্ক্রিনে সেটি দেখাবে।
  runApp(const ECafetariaApp());
}

// কাজ: পুরো অ্যাপের থিম, টাইটেল ও প্রথম পেজ সেট করার মূল StatelessWidget। | শব্দ: class, extends StatelessWidget (স্টেটহীন উইজেট)। | না লিখলে: runApp-এ দেওয়ার মতো মূল অ্যাপ ক্লাস থাকবে না। | পরিবর্তন: অ্যাপের বেসিক সেটআপ কাজ করবে না।
class ECafetariaApp extends StatelessWidget {
  // কাজ: কনস্ট্রাক্টর যা অপশনাল key নেয়। | শব্দ: const, super.key। | না লিখলে: const হিসেবে তৈরি করা যাবে না। | পরিবর্তন: স্ক্রিনে দৃশ্যমান পরিবর্তন নেই।
  const ECafetariaApp({super.key});
  // কাজ: ফ্লাটারকে বলে এই উইজেট স্ক্রিনে কী দেখাবে। | শব্দ: @override, Widget build(BuildContext context)। | না লিখলে: StatelessWidget-এর বাধ্যতামূলক মেথড না থাকায় এরর হবে। | পরিবর্তন: UI তৈরি হবে না।
  @override
  // কাজ: MaterialApp রিটার্ন করে যাতে টাইটেল, থিম ও প্রথম স্ক্রিন (LoginPage) থাকে। | শব্দ: MaterialApp (অ্যাপের রুট কন্টেইনার), => (এক লাইনের রিটার্ন)। | না লিখলে: নেভিগেশন ও Material থিম কাজ করবে না। | পরিবর্তন: অ্যাপের লুক ও রাউটিং নষ্ট হবে।
  Widget build(BuildContext context) => MaterialApp(
        // কাজ: অ্যাপ সুইচারে অ্যাপের নাম রোল অনুযায়ী 'E-Cafetaria Admin' বা 'E-Cafetaria' দেখায়। | শব্দ: title, ?: (টার্নারি অপারেটর)। | না লিখলে: অ্যাপের টাইটেল খালি থাকবে। | পরিবর্তন: লেখা বদলালে রিসেন্ট অ্যাপস তালিকায় সেই নাম দেখাবে।
        title: appRole == 'admin' ? 'E-Cafetaria Admin' : 'E-Cafetaria',
        // কাজ: স্ক্রিনের উপরের ডান কোনা থেকে লাল DEBUG ব্যানারটি সরায়। | শব্দ: debugShowCheckedModeBanner: false। | না লিখলে: ডিবাগ মোডে লাল DEBUG ফিতা দেখাবে। | পরিবর্তন: true করলে কোনায় DEBUG ব্যানার ফিরে আসবে।
        debugShowCheckedModeBanner: false,
        // কাজ: কমলা (deepOrange) রঙের Material 3 থিম তৈরি করে। | শব্দ: ThemeData, colorSchemeSeed, Colors.deepOrange, useMaterial3: true। | না লিখলে: ডিফল্ট নীল/বেগুনি থিম দেখাবে। | পরিবর্তন: Colors.teal দিলে সব বাটন ও হাইলাইট টিল রঙের হবে।
        theme: ThemeData(colorSchemeSeed: Colors.deepOrange, useMaterial3: true),
        // কাজ: অ্যাপ খুললে প্রথমে LoginPage দেখায় এবং appRole পাঠায়। | শব্দ: home, const LoginPage(role: appRole)। | না লিখলে: অ্যাপ খুললে কালো/এরর স্ক্রিন দেখাবে। | পরিবর্তন: সরাসরি StudentHome দিলে লগইন ছাড়াই হোমপেজ খুলবে।
        home: const LoginPage(role: appRole),
      );
}

// কাজ: স্ক্রিনের নিচে ছোট পপআপ বার্তা (SnackBar) দেখানোর শর্টকাট ফাংশন। | শব্দ: void toast, BuildContext c, String m, ScaffoldMessenger.of(c).showSnackBar। | না লিখলে: এরর বা সফলতার বার্তা দেখাতে অনেক কোড বারবার লিখতে হতো। | পরিবর্তন: Text(m)-এর রঙ বা সময় বদলালে পপআপের স্টাইল বদলাবে।
void toast(BuildContext c, String m) =>
    ScaffoldMessenger.of(c).showSnackBar(SnackBar(content: Text(m)));

// কাজ: সংখ্যাকে টাকার চিহ্ন '৳' সহ সুন্দর ফরম্যাটে টেক্সট বানায় (পূর্ণসংখ্যা হলে .00 বাদ দেয়)। | শব্দ: String taka(num v), toStringAsFixed, v % 1 == 0 ? 0 : 2। | না লিখলে: প্রতিবার টাকা দেখাতে আলাদা ফরম্যাটিং লিখতে হতো। | পরিবর্তন: '৳' বদলে 'BDT ' করলে স্ক্রিনে সব দামের আগে BDT দেখাবে।
String taka(num v) => '৳${v.toStringAsFixed(v % 1 == 0 ? 0 : 2)}';

// কাজ: যেকোনো StatefulWidget-এ নির্দিষ্ট সময় পরপর অটো-রিফ্রেশ (পোলিং) করার মিক্সিন। | শব্দ: mixin Poller<T extends StatefulWidget> on State<T>। | না লিখলে: অর্ডার পেজে লাইভ আপডেটের কোড আলাদা করে লিখতে হতো। | পরিবর্তন: মিক্সিন না থাকলে স্ক্রিন নিজে থেকে আপডেট হবে না।
mixin Poller<T extends StatefulWidget> on State<T> {
  // কাজ: পিরিয়ডিক টাইমারটি ধরে রাখে যাতে পেজ বন্ধ হলে বাতিল করা যায়। | শব্দ: Timer? (নাল হতে পারে এমন টাইমার), _t (প্রাইভেট)। | না লিখলে: টাইমার cancel করার রেফারেন্স থাকবে না। | পরিবর্তন: মেমোরি লিক হতে পারে।
  Timer? _t;
  // কাজ: প্রথমেই একবার ফাংশন চালায় এবং প্রতি secs (ডিফল্ট ৩) সেকেন্ড পরপর চালাতে থাকে। | শব্দ: void startPolling(VoidCallback f, {int secs = 3})। | না লিখলে: অটো-রিফ্রেশ শুরু করা যাবে না। | পরিবর্তন: secs: 10 দিলে ৩ সেকেন্ডের বদলে ১০ সেকেন্ড পরপর আপডেট হবে।
  void startPolling(VoidCallback f, {int secs = 3}) {
    // কাজ: পেজ খোলার সাথে সাথে প্রথমবার ডেটা লোড করে। | শব্দ: f() (কলব্যাক কল)। | না লিখলে: প্রথম ডেটা আসতে ৩ সেকেন্ড অপেক্ষা করতে হতো। | পরিবর্তন: স্ক্রিন শুরুতে ৩ সেকেন্ড খালি থাকত।
    f();
    // কাজ: প্রতি secs সেকেন্ড পরপর f ফাংশনটি চালায়। | শব্দ: Timer.periodic, Duration(seconds: secs)। | না লিখলে: শুধু একবারই লোড হবে, লাইভ আপডেট হবে না। | পরিবর্তন: স্ট্যাটাস বদলালে নিজে থেকে স্ক্রিনে আসবে না।
    _t = Timer.periodic(Duration(seconds: secs), (_) => f());
  }

  // কাজ: উইজেট স্ক্রিন থেকে সরে গেলে টাইমার বন্ধ করে রিসোর্স বাঁচায়। | শব্দ: @override, void dispose()। | না লিখলে: পেজ বন্ধ হলেও ব্যাকগ্রাউন্ডে API কল চলতেই থাকবে। | পরিবর্তন: অ্যাপ ধীর বা এরর হতে পারে।
  @override
  void dispose() {
    // কাজ: টাইমার চালু থাকলে সেটি বাতিল করে। | শব্দ: _t?.cancel() (নাল-সেফ কল)। | না লিখলে: টাইমার থামবে না। | পরিবর্তন: স্ক্রিন ছাড়ার পরও toast/setState এরর আসতে পারে।
    _t?.cancel();
    // কাজ: প্যারেন্ট State-এর মূল dispose চালায়। | শব্দ: super.dispose()। | না লিখলে: ফ্লাটার ফ্রেমওয়ার্ক এরর দেবে। | পরিবর্তন: উইজেট ঠিকমতো ক্লিনআপ হবে না।
    super.dispose();
  }
}

// ───────────────────────── Login ─────────────────────────
// কাজ: লগইন ও OTP দিয়ে অ্যাকাউন্ট তৈরির পেজ উইজেট। | শব্দ: class LoginPage extends StatefulWidget। | না লিখলে: লগইন স্ক্রিন থাকবে না। | পরিবর্তন: ব্যবহারকারী লগইন করতে পারবে না।
class LoginPage extends StatefulWidget {
  // কাজ: লগইন পেজটি স্টুডেন্ট নাকি অ্যাডমিনের জন্য তা ধরে রাখে। | শব্দ: final String role। | না লিখলে: কোন রোলে লগইন হবে জানা যাবে না। | পরিবর্তন: রোল সবসময় এক রকম হয়ে যাবে।
  final String role;
  // কাজ: কনস্ট্রাক্টর যা role নেওয়া বাধ্যতামূলক করে। | শব্দ: required this.role। | না লিখলে: রোল ছাড়া পেজ তৈরি হয়ে ভুল রোলে লগইন হতে পারে। | পরিবর্তন: টাইপ সেফটি কমবে।
  const LoginPage({super.key, required this.role});
  // কাজ: LoginPage-এর স্টেট অবজেক্ট তৈরি করে। | শব্দ: @override, State<LoginPage> createState()。 | না লিখলে: StatefulWidget-এর কম্পাইল এরর হবে। | পরিবর্তন: পেজ কাজ করবে না।
  @override
  State<LoginPage> createState() => _LoginPageState();
}

// কাজ: লগইন পেজের ইনপুট, বাটন স্টেট ও সার্ভার ডায়ালগ পরিচালনা করে। | শব্দ: class _LoginPageState extends State<LoginPage>। | না লিখলে: লগইনের লজিক ও UI রাখার জায়গা থাকবে না। | পরিবর্তন: ফর্ম কাজ করবে না।
class _LoginPageState extends State<LoginPage> {
  // কাজ: ইমেইল ইনপুটের লেখা ধরে রাখার কন্ট্রোলার। | শব্দ: final, TextEditingController()。 | না লিখলে: ইমেইল ইনপুট পড়া যাবে না। | পরিবর্তন: টাইপ করা ইমেইল সার্ভারে পাঠানো যাবে না।
  final email = TextEditingController();
  // কাজ: পাসওয়ার্ড ইনপুটের লেখা ধরে রাখার কন্ট্রোলার। | শব্দ: final pw。 | না লিখলে: পাসওয়ার্ড পড়া যাবে না। | পরিবর্তন: লগইন বা রেজিস্টার করা যাবে না।
  final pw = TextEditingController();
  // কাজ: রেজিস্ট্রেশনের সময় নাম ধরে রাখার কন্ট্রোলার। | শব্দ: final name। | না লিখলে: নাম ইনপুট নেওয়া যাবে না। | পরিবর্তন: নতুন অ্যাকাউন্টে নাম সেভ হবে না।
  final name = TextEditingController();
  // কাজ: ইমেইলে আসা OTP কোড ধরে রাখার কন্ট্রোলার। | শব্দ: final otp। | না লিখলে: OTP পড়া যাবে না। | পরিবর্তন: রেজিস্ট্রেশন ভেরিফাই হবে না।
  final otp = TextEditingController();
  // কাজ: রেজিস্টার মোড, OTP পাঠানো হয়েছে কিনা এবং লোডিং হচ্ছে কিনা তা ট্র্যাক করে। | শব্দ: bool (সত্য/মিথ্যা), false। | না লিখলে: স্ক্রিনের অবস্থা পরিবর্তন করা যাবে না। | পরিবর্তন: register = true রাখলে শুরুতেই লগইনের বদলে রেজিস্ট্রেশন ফর্ম দেখাবে।
  bool register = false, otpSent = false, busy = false;

  // কাজ: সেটিংস আইকনে চাপলে সার্ভার URL বদলানোর ডায়ালগ দেখায়। | শব্দ: Future<void> editServer() async। | না লিখলে: অ্যাপ থেকে সার্ভারের IP/URL বদলানো যাবে না। | পরিবর্তন: লোকাল IP বদলালে অ্যাপ আর কানেক্ট হবে না।
  Future<void> editServer() async {
    // কাজ: বর্তমান সার্ভার URL দিয়ে টেক্সট কন্ট্রোলার শুরু করে। | শব্দ: TextEditingController(text: Api.baseUrl)। | না লিখলে: ইনপুট বক্স ফাঁকা থাকবে। | পরিবর্তন: আগের URL দেখাবে না।
    final c = TextEditingController(text: Api.baseUrl);
    // কাজ: AlertDialog খুলে ব্যবহারকারীর Save বা Cancel সিদ্ধান্তের অপেক্ষা করে। | শব্দ: await showDialog<bool>। | না লিখলে: সার্ভার URL এডিট করার পপআপ আসবে না। | পরিবর্তন: সেটিংস বাটনে চাপলে কিছুই হবে না।
    final ok = await showDialog<bool>(
      context: context,
      // কাজ: ডায়ালগের ভেতরের ডিজাইন তৈরি করে। | শব্দ: builder: (d) => AlertDialog(...)। | না লিখলে: showDialog-এ এরর হবে। | পরিবর্তন: পপআপ দেখাবে না।
      builder: (d) => AlertDialog(
        // কাজ: ডায়ালগের শিরোনাম 'Server URL' দেখায়। | শব্দ: title, const Text('Server URL')। | না লিখলে: ডায়ালগের উপরে কোনো টাইটেল থাকবে না। | পরিবর্তন: লেখা বদলালে পপআপের শিরোনাম বদলাবে।
        title: const Text('Server URL'),
        // কাজ: বর্ডারসহ একটি টেক্সট ইনপুট বক্স দেখায়। | শব্দ: content, TextField, OutlineInputBorder()। | না লিখলে: নতুন URL লেখার জায়গা থাকবে না। | পরিবর্তন: শুধু পপআপ দেখাবে, লেখা যাবে না।
        content: TextField(controller: c, decoration: const InputDecoration(border: OutlineInputBorder())),
        // কাজ: ডায়ালগের নিচে Cancel ও Save বাটন দেখায়। | শব্দ: actions (বাটনের তালিকা)। | না লিখলে: ডায়ালগ বন্ধ বা সেভ করার বাটন থাকবে না। | পরিবর্তন: ব্যাক বাটন ছাড়া বের হওয়া যাবে না।
        actions: [
          // কাজ: Cancel চাপলে false ফেরত দিয়ে ডায়ালগ বন্ধ করে। | শব্দ: TextButton, Navigator.pop(d, false)। | না লিখলে: ক্যান্সেল বাটন থাকবে না। | পরিবর্তন: লেখা বদলালে বাটনের টেক্সট বদলাবে।
          TextButton(onPressed: () => Navigator.pop(d, false), child: const Text('Cancel')),
          // কাজ: Save চাপলে true ফেরত দিয়ে ডায়ালগ বন্ধ করে। | শব্দ: FilledButton, Navigator.pop(d, true)। | না লিখলে: নতুন URL সেভ করার বাটন থাকবে না। | পরিবর্তন: লেখা বদলালে সেভ বাটনের নাম বদলাবে।
          FilledButton(onPressed: () => Navigator.pop(d, true), child: const Text('Save')),
        ],
      ),
    );
    // কাজ: Save চাপা হলে নতুন URL সেভ করে। | শব্দ: if (ok == true), await Api.saveServer(c.text)। | না লিখলে: লেখা URL কোথাও সেভ হবে না। | পরিবর্তন: পুরোনো URL-ই থেকে যাবে।
    if (ok == true) await Api.saveServer(c.text);
  }

  // কাজ: নাম ও ইমেইল যাচাই করে সার্ভারে OTP পাঠানোর রিকোয়েস্ট করে। | শব্দ: Future<void> requestOtp() async। | না লিখলে: রেজিস্ট্রেশনের জন্য OTP পাওয়া যাবে না। | পরিবর্তন: Send OTP বাটন কাজ করবে না।
  Future<void> requestOtp() async {
    // কাজ: নাম খালি বা ইমেইলে '@' না থাকলে সতর্কবার্তা দেখিয়ে থামে। | শব্দ: trim().isEmpty, !email.text.contains('@')। | না লিখলে: ভুল/খালি তথ্যে সার্ভারে রিকোয়েস্ট চলে যাবে। | পরিবর্তন: ইউজার ভুল ইনপুটের কোনো মেসেজ দেখবে না।
    if (name.text.trim().isEmpty || !email.text.contains('@')) {
      return toast(context, 'Enter name and valid email');
    }
    // কাজ: লোডিং শুরু বোঝাতে busy = true করে। | শব্দ: setState, busy = true। | না লিখলে: বাটন ডিসেবল হবে না, ডাবল ক্লিক হতে পারে। | পরিবর্তন: ক্লিকের সময় বাটন সক্রিয় থাকবে।
    setState(() => busy = true);
    try {
      // কাজ: সার্ভারে OTP পাঠানোর API কল করে। | শব্দ: await Api.sendOtp(...)। | না লিখলে: OTP তৈরি বা ইমেইল হবে না। | পরিবর্তন: পরের ধাপে যাওয়া যাবে না।
      final res = await Api.sendOtp(email.text.trim(), widget.role);
      // কাজ: পেজ স্ক্রিনে না থাকলে আর কিছু করে না। | শব্দ: if (!mounted) return। | না লিখলে: পেজ বন্ধ থাকলে setState ক্র্যাশ করতে পারে। | পরিবর্তন: নিরাপদ রিটার্ন।
      if (!mounted) return;
      // কাজ: otpSent = true করে স্ক্রিনে OTP ও পাসওয়ার্ড ইনপুট দেখায়। | শব্দ: setState(() => otpSent = true)। | না লিখলে: OTP পাঠানোর পরও ফর্ম বদলাবে না। | পরিবর্তন: ইউজার OTP বসানোর বক্স দেখবে না।
      setState(() => otpSent = true);
      // কাজ: ইমেইল হলে 'OTP sent to email' নাহলে 'OTP logged on server' দেখায়। | শব্দ: toast, res['emailed'] == true। | না লিখলে: OTP গেছে কিনা ইউজার বুঝবে না। | পরিবর্তন: নিচের মেসেজের লেখা বদলাবে।
      toast(context, res['emailed'] == true ? 'OTP sent to email' : 'OTP logged on server');
    } catch (e) {
      // কাজ: এরর হলে স্ক্রিনের নিচে এরর মেসেজ দেখায়। | শব্দ: catch (e), if (mounted) toast(...)। | না লিখলে: কেন কাজ হলো না ইউজার জানবে না। | পরিবর্তন: এরর নীরবে হারিয়ে যাবে।
      if (mounted) toast(context, '$e');
    }
    // কাজ: কাজ শেষে busy = false করে বাটন আবার সক্রিয় করে। | শব্দ: if (mounted) setState(() => busy = false)। | না লিখলে: বাটন চিরতরে ডিসেবল হয়ে থাকবে। | পরিবর্তন: দ্বিতীয়বার ক্লিক করা যাবে না।
    if (mounted) setState(() => busy = false);
  }

  // কাজ: লগইন বা রেজিস্ট্রেশন ফর্ম সার্ভারে জমা দেয় এবং সফল হলে হোমপেজে নিয়ে যায়। | শব্দ: Future<void> submit() async। | না লিখলে: Login বা Register বাটন কাজ করবে না। | পরিবর্তন: অ্যাপের ভেতরে ঢোকা যাবে না।
  Future<void> submit() async {
    // কাজ: বাটন ডিসেবল করতে busy = true করে। | শব্দ: setState(() => busy = true)। | না লিখলে: একাধিকবার সাবমিট হতে পারে। | পরিবর্তন: বাটন ক্লিকযোগ্যই থেকে যাবে।
    setState(() => busy = true);
    try {
      // কাজ: ইমেইল, পাসওয়ার্ড ও রোল (রেজিস্টার হলে নাম ও OTP সহ) পাঠিয়ে লগইন/রেজিস্টার করে। | শব্দ: await Api.login(...)। | না লিখলে: সার্ভারে অথেনটিকেশন হবে না। | পরিবর্তন: টোকেন ছাড়া অর্ডার বা মেনু কাজ করবে না।
      await Api.login(
        email.text.trim(),
        pw.text,
        widget.role,
        name: register ? name.text.trim() : null,
        otp: register ? otp.text.trim() : null,
      );
      // কাজ: উইজেট না থাকলে নেভিগেট না করে ফিরে যায়। | শব্দ: if (!mounted) return। | না লিখলে: অ্যাসিঙ্ক শেষে এরর হতে পারে। | পরিবর্তন: নিরাপদ এক্সিট।
      if (!mounted) return;
      // কাজ: রোল অনুযায়ী AdminHome অথবা StudentHome ঠিক করে। | শব্দ: final page, widget.role == 'admin' ? ... : ...। | না লিখলে: কোন পেজে যাবে নির্ধারণ হবে না। | পরিবর্তন: পেজ উল্টে দিলে স্টুডেন্ট অ্যাডমিন স্ক্রিন দেখবে।
      final page = widget.role == 'admin' ? const AdminHome() : const StudentHome();
      // কাজ: লগইন পেজ ইতিহাস থেকে মুছে নতুন হোমপেজে নিয়ে যায়। | শব্দ: Navigator.pushAndRemoveUntil, (_) => false। | না লিখলে: লগইনের পরও একই পেজে আটকে থাকবে। | পরিবর্তন: ব্যাক চাপলে আবার লগইনে ফিরবে না (কারণ ইতিহাস মুছে ফেলা হয়েছে)।
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => page), (_) => false);
    } catch (e) {
      // কাজ: লগইন/রেজিস্টার ব্যর্থ হলে এরর বার্তা দেখায়। | শব্দ: catch (e), toast(context, '$e')। | না লিখলে: ভুল পাসওয়ার্ড দিলে কোনো মেসেজ আসবে না। | পরিবর্তন: ইউজার কারণ বুঝতে পারবে না।
      if (mounted) toast(context, '$e');
    }
    // কাজ: প্রসেস শেষে বাটন আবার সক্রিয় করে। | শব্দ: busy = false। | না লিখলে: ভুল হলে আর চেষ্টা করা যাবে না। | পরিবর্তন: বাটন আটকে থাকবে।
    if (mounted) setState(() => busy = false);
  }

  // কাজ: লগইন ও রেজিস্ট্রেশন স্ক্রিনের পুরো UI তৈরি করে। | শব্দ: @override, Widget build(BuildContext context)। | না লিখলে: পেজ রেন্ডার হবে না। | পরিবর্তন: স্ক্রিন খালি থাকবে।
  @override
  Widget build(BuildContext context) {
    // কাজ: রোল অ্যাডমিন কিনা তা বুলিয়ান ভ্যারিয়েবলে রাখে। | শব্দ: final isAdmin = widget.role == 'admin'। | না লিখলে: নিচে বারবার তুলনা লিখতে হতো। | পরিবর্তন: কোড বড় হতো।
    final isAdmin = widget.role == 'admin';
    // কাজ: AppBar ও body সহ পেজের মূল কাঠামো Scaffold রিটার্ন করে। | শব্দ: return Scaffold(...)। | না লিখলে: Material পেজের কাঠামো থাকবে না। | পরিবর্তন: কালো ব্যাকগ্রাউন্ড ও এরর।
    return Scaffold(
      // কাজ: উপরের বারে ডানদিকে সেটিংস (সার্ভার URL) আইকন বাটন রাখে। | শব্দ: appBar: AppBar, actions, IconButton, Icons.settings, onPressed: editServer। | না লিখলে: সেটিংস গিয়ার আইকন দেখাবে না। | পরিবর্তন: অ্যাপ থেকে সার্ভার URL পাল্টানো যাবে না।
      appBar: AppBar(actions: [IconButton(icon: const Icon(Icons.settings), onPressed: editServer)]),
      // কাজ: ফর্মটিকে স্ক্রিনের মাঝখানে বসায় এবং ছোট স্ক্রিনে স্ক্রলযোগ্য রাখে। | শব্দ: body: Center, SingleChildScrollView, padding: EdgeInsets.all(24)। | না লিখলে: কীবোর্ড খুললে স্ক্রিন ওভারফ্লো এরর দেবে। | পরিবর্তন: padding বাড়ালে চারপাশে বেশি ফাঁকা জায়গা থাকবে।
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          // কাজ: আইকন, টাইটেল ও ইনপুট ফিল্ডগুলো উপর-নিচ সাজায়। | শব্দ: Column(children: [...])। | না লিখলে: একাধিক উইজেট একসাথে রাখা যাবে না। | পরিবর্তন: Row দিলে সব পাশাপাশি হয়ে ভেঙে যাবে।
          child: Column(children: [
            // কাজ: রেস্তোরাঁর বড় কমলা আইকন দেখায়। | শব্দ: Icon(Icons.restaurant, size: 64, color: Colors.deepOrange)। | না লিখলে: উপরে লোগো আইকন থাকবে না। | পরিবর্তন: size বা color বদলালে আইকনের মাপ ও রঙ বদলাবে।
            const Icon(Icons.restaurant, size: 64, color: Colors.deepOrange),
            // কাজ: আইকন ও টাইটেলের মাঝে ৮ পিক্সেল ফাঁকা রাখে। | শব্দ: const SizedBox(height: 8)। | না লিখলে: আইকন ও লেখা গায়ে গায়ে লেগে থাকবে। | পরিবর্তন: 24 দিলে গ্যাপ বড় হবে।
            const SizedBox(height: 8),
            // কাজ: 'E-Cafetaria Admin' বা 'E-Cafetaria' মোটা বড় লেখায় দেখায়। | শব্দ: Text, fontSize: 26, fontWeight: FontWeight.bold। | না লিখলে: অ্যাপের নাম দেখাবে না। | পরিবর্তন: লেখা বা fontSize বদলালে হেডিং বদলাবে।
            Text(isAdmin ? 'E-Cafetaria Admin' : 'E-Cafetaria', style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            // কাজ: টাইটেল ও ফর্মের মাঝে ২৪ পিক্সেল ফাঁকা রাখে। | শব্দ: const SizedBox(height: 24)। | না লিখলে: টাইটেল আর ইনপুট বক্স লেগে থাকবে। | পরিবর্তন: গ্যাপ কমবে বা বাড়বে।
            const SizedBox(height: 24),
            // কাজ: যদি register false হয় তবে সাধারণ লগইনের ইমেইল, পাসওয়ার্ড ও Login বাটন দেখায়। | শব্দ: if (!register) ...[ (স্প্রেড অপারেটর দিয়ে তালিকা যোগ)। | না লিখলে: লগইন ফর্ম দেখাবে না। | পরিবর্তন: সবসময় রেজিস্ট্রেশন ফর্মই দেখাবে।
            if (!register) ...[
              // কাজ: ইমেইল লেখার ইনপুট বক্স দেখায় (ইমেইল কীবোর্ড সহ)। | শব্দ: TextField, TextInputType.emailAddress, OutlineInputBorder()। | না লিখলে: ইমেইল টাইপ করা যাবে না। | পরিবর্তন: labelText বদলালে বক্সের উপরের লেখা বদলাবে।
              TextField(controller: email, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder())),
              // কাজ: দুই ইনপুট বক্সের মাঝে ১২ পিক্সেল ফাঁকা রাখে। | শব্দ: const SizedBox(height: 12)। | না লিখলে: বক্স দুটি গায়ে লেগে থাকবে। | পরিবর্তন: গ্যাপ কমবে-বাড়বে।
              const SizedBox(height: 12),
              // কাজ: পাসওয়ার্ড লেখার বক্স দেখায় যেখানে অক্ষরগুলো ডট হয়ে লুকানো থাকে। | শব্দ: obscureText: true। | না লিখলে: পাসওয়ার্ড লেখার বক্স থাকবে না। | পরিবর্তন: obscureText: false করলে পাসওয়ার্ডের লেখা স্পষ্ট দেখা যাবে।
              TextField(controller: pw, obscureText: true, decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder())),
              // কাজ: পাসওয়ার্ড ও Login বাটনের মাঝে ১৬ পিক্সেল ফাঁকা রাখে। | শব্দ: const SizedBox(height: 16)। | না লিখলে: বাটন বক্সের সাথে লেগে থাকবে। | পরিবর্তন: গ্যাপ বদলাবে।
              const SizedBox(height: 16),
              // কাজ: পুরো প্রস্থ জুড়ে ৪৮ পিক্সেল উঁচু Login বাটন দেখায়; busy হলে ডিসেবল থাকে। | শব্দ: SizedBox(width: double.infinity, height: 48), FilledButton, busy ? null : submit। | না লিখলে: লগইন করার বাটন থাকবে না। | পরিবর্তন: width বাদ দিলে বাটনটি শুধু 'Login' লেখার সমান ছোট হবে।
              SizedBox(width: double.infinity, height: 48, child: FilledButton(onPressed: busy ? null : submit, child: const Text('Login'))),
            // কাজ: রেজিস্ট্রেশন মোডে থাকলে এবং OTP না পাঠানো হলে নাম, ইমেইল ও Send OTP বাটন দেখায়। | শব্দ: else if (!otpSent) ...[। | না লিখলে: OTP চাওয়ার ধাপ আসবে না। | পরিবর্তন: নতুন অ্যাকাউন্ট খোলা যাবে না।
            ] else if (!otpSent) ...[
              // কাজ: ব্যবহারকারীর নাম লেখার বক্স। | শব্দ: TextField(controller: name, labelText: 'Name')। | না লিখলে: নাম নেওয়া যাবে না। | পরিবর্তন: বক্সের লেবেল বদলালে নাম লেখার নির্দেশ বদলাবে।
              TextField(controller: name, decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder())),
              // কাজ: ১২ পিক্সেল উল্লম্ব ফাঁকা। | শব্দ: SizedBox(height: 12)। | না লিখলে: বক্স দুটি লেগে থাকবে। | পরিবর্তন: ফাঁকা জায়গা কমবে-বাড়বে।
              const SizedBox(height: 12),
              // কাজ: রেজিস্ট্রেশনের জন্য ইমেইল বক্স। | শব্দ: TextField(controller: email)। | না লিখলে: ইমেইল লেখা যাবে না। | পরিবর্তন: Send OTP কাজ করবে না।
              TextField(controller: email, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder())),
              // কাজ: ১৬ পিক্সেল ফাঁকা। | শব্দ: SizedBox(height: 16)। | না লিখলে: বাটন লেগে থাকবে। | পরিবর্তন: গ্যাপ বদলাবে।
              const SizedBox(height: 16),
              // কাজ: পুরো প্রস্থের Send OTP বাটন যা চাপলে requestOtp চালায়। | শব্দ: FilledButton, onPressed: busy ? null : requestOtp। | না লিখলে: OTP পাঠানোর বাটন থাকবে না। | পরিবর্তন: লেখা বদলালে বাটনের টেক্সট বদলাবে।
              SizedBox(width: double.infinity, height: 48, child: FilledButton(onPressed: busy ? null : requestOtp, child: const Text('Send OTP'))),
            // কাজ: OTP পাঠানো হয়ে গেলে ইমেইল দেখিয়ে OTP, নতুন পাসওয়ার্ড ও Register বাটন দেখায়। | শব্দ: else ...[। | না লিখলে: OTP যাচাই করার ফর্ম আসবে না। | পরিবর্তন: রেজিস্ট্রেশন সম্পন্ন করা যাবে না।
            ] else ...[
              // কাজ: যে ইমেইলে OTP গেছে তা সেমি-বোল্ড করে দেখায়। | শব্দ: Text(email.text.trim()), FontWeight.w600। | না লিখলে: কোন ইমেইলে কোড গেছে তা উপরে দেখাবে না। | পরিবর্তন: রঙ/সাইজ বদলালে ইমেইল লেখার স্টাইল বদলাবে।
              Text(email.text.trim(), style: const TextStyle(fontWeight: FontWeight.w600)),
              // কাজ: ১২ পিক্সেল ফাঁকা। | শব্দ: SizedBox(height: 12)। | না লিখলে: ইমেইল ও OTP বক্স লেগে থাকবে। | পরিবর্তন: গ্যাপ বদলাবে।
              const SizedBox(height: 12),
              // কাজ: সংখ্যা কীবোর্ডসহ OTP কোড লেখার বক্স। | শব্দ: TextField(controller: otp), TextInputType.number। | না লিখলে: OTP বসানোর জায়গা থাকবে না। | পরিবর্তন: TextInputType.text করলে সাধারণ অক্ষরের কীবোর্ড খুলবে।
              TextField(controller: otp, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'OTP', border: OutlineInputBorder())),
              // কাজ: ১২ পিক্সেল ফাঁকা। | শব্দ: SizedBox(height: 12)। | না লিখলে: বক্স দুটি লেগে থাকবে। | পরিবর্তন: গ্যাপ বদলাবে।
              const SizedBox(height: 12),
              // কাজ: নতুন পাসওয়ার্ড সেট করার লুকানো ইনপুট বক্স। | শব্দ: TextField(controller: pw, obscureText: true)। | না লিখলে: পাসওয়ার্ড সেট করা যাবে না। | পরিবর্তন: obscureText: false করলে পাসওয়ার্ড দেখা যাবে।
              TextField(controller: pw, obscureText: true, decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder())),
              // কাজ: ১৬ পিক্সেল ফাঁকা। | শব্দ: SizedBox(height: 16)। | না লিখলে: বাটন লেগে থাকবে। | পরিবর্তন: গ্যাপ বদলাবে।
              const SizedBox(height: 16),
              // কাজ: পুরো প্রস্থের Register বাটন যা submit() চালায়। | শব্দ: FilledButton, Text('Register')। | না লিখলে: রেজিস্টার সম্পন্ন করার বাটন থাকবে না। | পরিবর্তন: বাটনের লেখা বদলাবে।
              SizedBox(width: double.infinity, height: 48, child: FilledButton(onPressed: busy ? null : submit, child: const Text('Register'))),
              // কাজ: Resend OTP ও Back বাটন পাশাপাশি মাঝখানে দেখায়। | শব্দ: Row, MainAxisAlignment.center। | না লিখলে: পুনরায় OTP পাঠানো বা পেছনে যাওয়া যাবে না। | পরিবর্তন: MainAxisAlignment.spaceBetween দিলে বাটন দুটি দুই পাশে সরে যাবে।
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                // কাজ: আবার OTP পাঠানোর টেক্সট বাটন। | শব্দ: TextButton, requestOtp, 'Resend OTP'। | না লিখলে: কোড না পেলে আবার পাঠানো যাবে না। | পরিবর্তন: লেখা বদলালে বাটনের টেক্সট বদলাবে।
                TextButton(onPressed: busy ? null : requestOtp, child: const Text('Resend OTP')),
                // কাজ: আগের ধাপে ফিরে যেতে otpSent = false করে ও OTP বক্স খালি করে। | শব্দ: TextButton, otp.clear(), 'Back'। | না লিখলে: ইমেইল ভুল হলে পেছনে যাওয়া যাবে না। | পরিবর্তন: লেখা বদলালে বাটনের টেক্সট বদলাবে।
                TextButton(onPressed: busy ? null : () => setState(() { otpSent = false; otp.clear(); }), child: const Text('Back')),
              ]),
            ],
            // কাজ: লগইন ও Create account মোডের মধ্যে অদলবদল করার বাটন। | শব্দ: TextButton, register = !register। | না লিখলে: নতুন অ্যাকাউন্ট খোলার অপশন পাওয়া যাবে না। | পরিবর্তন: লেখা বদলালে নিচের টগল বাটনের টেক্সট বদলাবে।
            TextButton(
              onPressed: busy ? null : () => setState(() { register = !register; otpSent = false; otp.clear(); }),
              child: Text(register ? 'Login' : 'Create account'),
            ),
          ]),
        ),
      ),
    );
  }
}

// কাজ: হোমপেজের উপরের AppBar বানায় যেখানে টাইটেল ও লগআউট বাটন থাকে। | শব্দ: AppBar bar(BuildContext c, String title)。 | না লিখলে: স্টুডেন্ট ও অ্যাডমিন হোমে আলাদা করে AppBar লিখতে হতো। | পরিবর্তন: টাইটেল বা লগআউট আইকন বদলালে দুই পেজেই বদলাবে।
AppBar bar(BuildContext c, String title) => AppBar(
      // কাজ: AppBar-এ পেজের নাম দেখায়। | শব্দ: title: Text(title)। | না লিখলে: উপরের বারে কোনো নাম থাকবে না। | পরিবর্তন: টাইটেলের লেখা বদলাবে।
      title: Text(title),
      // কাজ: ডানদিকে অ্যাকশন বাটন হিসেবে লগআউট আইকন রাখে। | শব্দ: actions: [IconButton(...)]। | না লিখলে: লগআউট করার বাটন থাকবে না। | পরিবর্তন: ইউজার সাইন-আউট করতে পারবে না।
      actions: [
        IconButton(
          // কাজ: লগআউট আইকন দেখায়। | শব্দ: icon: const Icon(Icons.logout)। | না লিখলে: আইকন ছাড়া এরর হবে। | পরিবর্তন: অন্য আইকন দিলে সেটি দেখাবে।
          icon: const Icon(Icons.logout),
          // কাজ: চাপলে টোকেন মুছে লগইন পেজে ফেরত পাঠায়। | শব্দ: onPressed, Api.logout(), Navigator.pushAndRemoveUntil। | না লিখলে: লগআউট বাটন কাজ করবে না। | পরিবর্তন: pushAndRemoveUntil না করলে ব্যাক চেপে আবার ভেতরে ঢোকা যেত।
          onPressed: () {
            Api.logout();
            Navigator.pushAndRemoveUntil(c, MaterialPageRoute(builder: (_) => const LoginPage(role: appRole)), (_) => false);
          },
        ),
      ],
    );

// ───────────────────────── Student ─────────────────────────
// কাজ: স্টুডেন্টের মূল হোম স্ক্রিন (Menu ও Orders ট্যাব সহ)। | শব্দ: class StudentHome extends StatefulWidget। | না লিখলে: স্টুডেন্ট অ্যাপের ড্যাশবোর্ড থাকবে না। | পরিবর্তন: লগইনের পর যাওয়ার জায়গা থাকবে না।
class StudentHome extends StatefulWidget {
  // কাজ: কনস্ট্রাক্টর। | শব্দ: const StudentHome({super.key})। | না লিখলে: const হিসেবে ব্যবহার করা যাবে না। | পরিবর্তন: দৃশ্যমান পরিবর্তন নেই।
  const StudentHome({super.key});
  // কাজ: স্টেট তৈরি করে। | শব্দ: @override, State<StudentHome> createState()。 | না লিখলে: কম্পাইল এরর। | পরিবর্তন: কাজ করবে না।
  @override
  State<StudentHome> createState() => _StudentHomeState();
}

// কাজ: স্টুডেন্টের কোন ট্যাব (0=Menu, 1=Orders) চালু আছে তা নিয়ন্ত্রণ করে। | শব্দ: class _StudentHomeState extends State<StudentHome>। | না লিখলে: ট্যাব পরিবর্তন করা যাবে না। | পরিবর্তন: শুধু এক পেজ দেখাবে।
class _StudentHomeState extends State<StudentHome> {
  // কাজ: বর্তমান নির্বাচিত ট্যাবের ইনডেক্স (0 মানে মেনু)। | শব্দ: int tab = 0। | না লিখলে: কোন ট্যাব দেখাবে জানা যাবে না। | পরিবর্তন: tab = 1 দিলে অ্যাপ খুলেই Orders ট্যাব দেখাবে।
  int tab = 0;
  // কাজ: উপরের বার, মাঝের ট্যাব বডি এবং নিচের NavigationBar তৈরি করে। | শব্দ: @override, Widget build। | না লিখলে: স্ক্রিন রেন্ডার হবে না। | পরিবর্তন: খালি থাকবে।
  @override
  Widget build(BuildContext context) => Scaffold(
        // কাজ: 'E-Cafetaria' শিরোনামের AppBar যোগ করে। | শব্দ: appBar: bar(context, 'E-Cafetaria')। | না লিখলে: উপরে বার ও লগআউট বাটন থাকবে না। | পরিবর্তন: নাম বদলালে উপরের হেডার বদলাবে।
        appBar: bar(context, 'E-Cafetaria'),
        // কাজ: tab 0 হলে MenuTab (অর্ডার শেষে tab=1 করার কলব্যাক সহ) নাহলে MyOrdersTab দেখায়। | শব্দ: body: tab == 0 ? MenuTab(...) : const MyOrdersTab()。 | না লিখলে: মাঝখানে কোনো কনটেন্ট দেখাবে না। | পরিবর্তন: অর্ডার শেষে সরাসরি Orders ট্যাবে নেওয়ার বদলে Menu-তেই রাখা যেত।
        body: tab == 0 ? MenuTab(onOrdered: () => setState(() => tab = 1)) : const MyOrdersTab(),
        // কাজ: নিচের নেভিগেশন বার তৈরি করে। | শব্দ: bottomNavigationBar: NavigationBar(...)। | না লিখলে: Menu ও Orders ট্যাবের মধ্যে যাওয়া যাবে না। | পরিবর্তন: নিচের বারটি স্ক্রিন থেকে গায়েব হবে।
        bottomNavigationBar: NavigationBar(
          // কাজ: কোন ট্যাব হাইলাইট থাকবে তা জানায়। | শব্দ: selectedIndex: tab। | না লিখলে: ভুল ট্যাব হাইলাইট দেখাবে। | পরিবর্তন: সর্বদা প্রথম ট্যাব হাইলাইট থাকলে বিভ্রান্তি হবে।
          selectedIndex: tab,
          // কাজ: ট্যাবে চাপলে tab ইনডেক্স বদলে স্ক্রিন রিফ্রেশ করে। | শব্দ: onDestinationSelected: (i) => setState(() => tab = i)। | না লিখলে: ট্যাবে ক্লিক করলেও পেজ বদলাবে না। | পরিবর্তন: ট্যাব অচল হয়ে যাবে।
          onDestinationSelected: (i) => setState(() => tab = i),
          // কাজ: নিচের বারের দুটি ট্যাব আইটেম। | শব্দ: destinations: const [...]। | না লিখলে: ট্যাবের আইকন ও নাম থাকবে না। | পরিবর্তন: NavigationBar এরর দেবে।
          destinations: const [
            // কাজ: মেনু ট্যাবের আইকন ও লেখা। | শব্দ: NavigationDestination, Icons.restaurant_menu, label: 'Menu'। | না লিখলে: মেনু ট্যাব থাকবে না। | পরিবর্তন: label বদলালে নিচের লেখা বদলাবে।
            NavigationDestination(icon: Icon(Icons.restaurant_menu), label: 'Menu'),
            // কাজ: অর্ডার ট্যাবের আইকন ও লেখা। | শব্দ: NavigationDestination, Icons.receipt_long, label: 'Orders'। | না লিখলে: অর্ডার ট্যাব থাকবে না। | পরিবর্তন: label বদলালে নিচের লেখা বদলাবে।
            NavigationDestination(icon: Icon(Icons.receipt_long), label: 'Orders'),
          ],
        ),
      );
}

// কাজ: খাবারের মেনু দেখা, কার্টে যোগ করা ও পেমেন্ট করার ট্যাব। | শব্দ: class MenuTab extends StatefulWidget। | না লিখলে: স্টুডেন্ট খাবার অর্ডার করতে পারবে না। | পরিবর্তন: মেনু স্ক্রিন থাকবে না।
class MenuTab extends StatefulWidget {
  // কাজ: অর্ডার সফল হলে প্যারেন্টকে জানানোর কলব্যাক। | শব্দ: final VoidCallback onOrdered। | না লিখলে: অর্ডারের পর অটোমেটিক Orders ট্যাবে নেওয়া যাবে না। | পরিবর্তন: অর্ডার করে মেনু পেজেই থেকে যাবে।
  final VoidCallback onOrdered;
  // কাজ: কনস্ট্রাক্টর। | শব্দ: required this.onOrdered। | না লিখলে: কলব্যাক মিস হতে পারে। | পরিবর্তন: দৃশ্যমান পরিবর্তন নেই।
  const MenuTab({super.key, required this.onOrdered});
  // কাজ: স্টেট তৈরি করে। | শব্দ: createState()。 | না লিখলে: কম্পাইল এরর। | পরিবর্তন: কাজ করবে না।
  @override
  State<MenuTab> createState() => _MenuTabState();
}

// কাজ: মেনু ডেটা লোড, কার্ট হিসাব ও চেকআউট পরিচালনা করে। | শব্দ: class _MenuTabState extends State<MenuTab>। | না লিখলে: মেনু ও কার্টের লজিক থাকবে না। | পরিবর্তন: মেনু কাজ করবে না।
class _MenuTabState extends State<MenuTab> {
  // কাজ: সার্ভার থেকে আসা খাবারের তালিকা রাখে। | শব্দ: List menu = []। | না লিখলে: খাবার স্টোর করার লিস্ট থাকবে না। | পরিবর্তন: মেনু দেখানো যাবে না।
  List menu = [];
  // কাজ: লোড করতে এরর হলে তার টেক্সট ধরে রাখে। | শব্দ: String? error। | না লিখলে: নেটওয়ার্ক এরর হলে Retry স্ক্রিন দেখানো যাবে না। | পরিবর্তন: শুধু ফাঁকা স্ক্রিন দেখাবে।
  String? error;
  // কাজ: কোন খাবারের ID কয়টি নেওয়া হয়েছে তা ম্যাপে রাখে। | শব্দ: final cart = <int, int>{}। | না লিখলে: কার্টের পরিমাণ মনে রাখা যাবে না। | পরিবর্তন: অর্ডার করা যাবে না।
  final cart = <int, int>{};

  // কাজ: ট্যাব চালু হওয়ার সাথে সাথে মেনু লোড করে। | শব্দ: @override, void initState(), load()। | না লিখলে: পেজ খুললে খাবার লোড হবে না। | পরিবর্তন: মেনু খালি দেখাবে।
  @override
  void initState() {
    super.initState();
    load();
  }

  // কাজ: API থেকে মেনু তালিকা আনে এবং স্ক্রিন আপডেট করে। | শব্দ: Future<void> load() async। | না লিখলে: সার্ভার থেকে খাবার আনা যাবে না। | পরিবর্তন: মেনু দেখাবে না।
  Future<void> load() async {
    try {
      // কাজ: GET /menu কল করে খাবারের তালিকা নেয়। | শব্দ: await Api.call('GET', '/menu')। | না লিখলে: ডেটা আসবে না। | পরিবর্তন: মেনু খালি থাকবে।
      final m = await Api.call('GET', '/menu');
      // কাজ: মেনু সেট করে ও আগের এরর মুছে ফেলে। | শব্দ: if (mounted) setState(...)। | না লিখলে: UI-তে খাবার আসবে না। | পরিবর্তন: স্ক্রিন আপডেট হবে না।
      if (mounted) setState(() { menu = m; error = null; });
    } catch (e) {
      // কাজ: এরর হলে error ভ্যারিয়েবলে রাখে যাতে Retry বাটন দেখায়। | শব্দ: if (mounted) setState(() => error = '$e')। | না লিখলে: এরর হলে ইউজার কিছুই বুঝতে পারবে না। | পরিবর্তন: Retry স্ক্রিন আসবে না।
      if (mounted) setState(() => error = '$e');
    }
  }

  // কাজ: কার্টে থাকা সব খাবারের মোট দাম হিসাব করে। | শব্দ: num get total => menu.fold<num>(...)। | না লিখলে: মোট বিল বের করা যাবে না। | পরিবর্তন: বাটনে মোট টাকা দেখানো যাবে না।
  num get total => menu.fold<num>(0, (s, m) => s + (cart[m['id']] ?? 0) * m['price']);
  // কাজ: কার্টে মোট কয়টি আইটেম আছে তা যোগ করে। | শব্দ: int get count => cart.values.fold(...)। | না লিখলে: কার্ট খালি নাকি ভর্তি বোঝা যাবে না। | পরিবর্তন: নিচের Order বাটন লুকানো/দেখানো যাবে না।
  int get count => cart.values.fold(0, (a, b) => a + b);

  // কাজ: নিচে পেমেন্ট মেথড বাছাইয়ের শীট খুলে অর্ডার সার্ভারে পাঠায়। | শব্দ: Future<void> checkout() async। | না লিখলে: অর্ডার কনফার্ম করা যাবে না। | পরিবর্তন: Order বাটনে চাপলে কিছুই হবে না।
  Future<void> checkout() async {
    // কাজ: নিচে স্লাইড-আপ মেনু দেখিয়ে পেমেন্ট মেথড নির্বাচন করে। | শব্দ: await showModalBottomSheet<String>। | না লিখলে: পেমেন্ট অপশন আসবে না। | পরিবর্তন: সরাসরি এক মেথডে অর্ডার হবে।
    final method = await showModalBottomSheet<String>(
      context: context,
      builder: (c) => SafeArea(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          // কাজ: মোট বিল মোটা বড় অক্ষরে দেখায়। | শব্দ: ListTile, taka(total), fontSize: 20, FontWeight.bold। | না লিখলে: শীটে মোট টাকা দেখাবে না। | পরিবর্তন: সাইজ বাড়ালে টাকার লেখা আরও বড় হবে।
          ListTile(title: Text(taka(total), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
          // কাজ: 'Pay with bKash' অপশন দেখায় (চাপলে কিছু করে না)। | শব্দ: ListTile, Icons.phone_android, onTap: () {}। | না লিখলে: বিকাশ অপশন দেখাবে না। | পরিবর্তন: onTap-এ Navigator.pop(c, 'bkash') দিলে এটি সক্রিয় হয়ে অর্ডার নেবে।
          ListTile(leading: const Icon(Icons.phone_android), title: const Text('Pay with bKash'), onTap: () {}),
          // কাজ: 'Pay with Nagad' অপশন দেখায় (চাপলে কিছু করে না)। | শব্দ: ListTile, Icons.account_balance_wallet, onTap: () {}। | না লিখলে: নগদ অপশন দেখাবে না। | পরিবর্তন: onTap-এ কাজ দিলে নগদ পেমেন্ট নেবে।
          ListTile(leading: const Icon(Icons.account_balance_wallet), title: const Text('Pay with Nagad'), onTap: () {}),
          // কাজ: 'Pay Cash' অপশন দেখায় যা চাপলে 'cash' রিটার্ন করে শীট বন্ধ করে। | শব্দ: ListTile, Icons.payments, Navigator.pop(c, 'cash')। | না লিখলে: ক্যাশে অর্ডার করা যাবে না। | পরিবর্তন: লেখা বদলালে অপশনের নাম বদলাবে।
          ListTile(leading: const Icon(Icons.payments), title: const Text('Pay Cash'), onTap: () => Navigator.pop(c, 'cash')),
        ]),
      ),
    );
    // কাজ: কোনো মেথড না বেছে শীট বন্ধ করলে অর্ডার না করে ফিরে যায়। | শব্দ: if (method == null) return। | না লিখলে: নাল মেথডে সার্ভারে এরর কল যাবে। | পরিবর্তন: অপ্রয়োজনীয় এরর টোস্ট দেখাত।
    if (method == null) return;
    try {
      // কাজ: POST /orders কল করে মেথড ও কার্টের আইটেমগুলো সার্ভারে পাঠায়। | শব্দ: await Api.call('POST', '/orders', {...})। | না লিখলে: অর্ডার তৈরি হবে না। | পরিবর্তন: পেমেন্ট শীট বন্ধ হয়েই কাজ শেষ হয়ে যাবে।
      await Api.call('POST', '/orders', {
        'method': method,
        'items': [for (final e in cart.entries) if (e.value > 0) {'id': e.key, 'qty': e.value}],
      });
      // কাজ: অর্ডার শেষে কার্ট খালি করে। | শব্দ: cart.clear()। | না লিখলে: আগের আইটেম কার্টে থেকেই যাবে। | পরিবর্তন: পরের অর্ডারেও পুরোনো আইটেম যোগ হয়ে থাকবে।
      cart.clear();
      // কাজ: Orders ট্যাবে সুইচ করার জন্য কলব্যাক ডাকে। | শব্দ: widget.onOrdered()। | না লিখলে: মেনু পেজেই থেকে যাবে। | পরিবর্তন: ইউজারকে নিজে Orders ট্যাবে যেতে হবে।
      widget.onOrdered();
    } catch (e) {
      // কাজ: অর্ডার ব্যর্থ হলে এরর দেখায়। | শব্দ: catch (e), toast(context, '$e')। | না লিখলে: সমস্যা হলে ইউজার জানবে না। | পরিবর্তন: নীরব ব্যর্থতা।
      if (mounted) toast(context, '$e');
    }
  }

  // কাজ: মেনু তালিকা, ক্যাটাগরি, যোগ/বিয়োগ বাটন এবং নিচের Order বাটন তৈরি করে। | শব্দ: @override, Widget build। | না লিখলে: মেনু দেখাবে না। | পরিবর্তন: স্ক্রিন খালি থাকবে।
  @override
  Widget build(BuildContext context) {
    // কাজ: এরর থাকলে এরর লেখা ও Retry বাটন দেখায়। | শব্দ: if (error != null) return Center(...)। | না লিখলে: এরর হলে খালি সাদা স্ক্রিন থাকবে। | পরিবর্তন: Retry বাটন চাপলে আবার load() চলবে।
    if (error != null) return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Text(error!), TextButton(onPressed: load, child: const Text('Retry'))]));
    // কাজ: মেনু থেকে ইউনিক ক্যাটাগরিগুলোর তালিকা বের করে। | শব্দ: menu.map(...).toSet().toList()। | না লিখলে: ক্যাটাগরি অনুযায়ী ভাগ করা যাবে না। | পরিবর্তন: সব খাবার একসাথে মিশে থাকত।
    final cats = menu.map((m) => m['category']).toSet().toList();
    // কাজ: উপরে মেনু লিস্ট ও নিচে Order বাটন রাখার Column রিটার্ন করে। | শব্দ: return Column(children: [...])। | না লিখলে: লিস্ট ও বাটন একসাথে রাখা যাবে না। | পরিবর্তন: বাটন থাকবে না বা ওভারফ্লো হবে।
    return Column(children: [
      // কাজ: মেনু লিস্টটিকে স্ক্রিনের বাকি সব জায়গা দেয়। | শব্দ: Expanded। | না লিখলে: ListView হাইট না পেয়ে ক্র্যাশ করবে। | পরিবর্তন: স্ক্রিন ভেঙে লাল এরর দেখাবে।
      Expanded(
        // কাজ: নিচে টানলে মেনু রিফ্রেশ হওয়ার সুবিধা দেয়। | শব্দ: RefreshIndicator(onRefresh: load)। | না লিখলে: পুল-টু-রিফ্রেশ কাজ করবে না। | পরিবর্তন: নতুন খাবার এলে অ্যাপ রিস্টার্ট না করলে আসবে না।
        child: RefreshIndicator(
          onRefresh: load,
          // কাজ: স্ক্রলযোগ্য তালিকা তৈরি করে। | শব্দ: ListView(children: [...])। | না লিখলে: খাবার বেশি হলে স্ক্রল করা যাবে না। | পরিবর্তন: নিচের খাবার কেটে যাবে।
          child: ListView(children: [
            // কাজ: প্রতিটি ক্যাটাগরির জন্য শিরোনাম ও খাবারগুলো তৈরি করে। | শব্দ: for (final c in cats) ...[। | না লিখলে: তালিকা তৈরি হবে না। | পরিবর্তন: মেনু খালি দেখাবে।
            for (final c in cats) ...[
              // কাজ: ক্যাটাগরির নাম প্যাডিংসহ দেখায়। | শব্দ: Padding, EdgeInsets.fromLTRB(16, 16, 16, 4), Text(c)। | না লিখলে: ক্যাটাগরির নাম দেখাবে না। | পরিবর্তন: titleLarge দিলে শিরোনাম আরও বড় দেখাবে।
              Padding(padding: const EdgeInsets.fromLTRB(16, 16, 16, 4), child: Text(c, style: Theme.of(context).textTheme.titleMedium)),
              // কাজ: ওই ক্যাটাগরির প্রতিটি খাবারের জন্য সারি তৈরি করে। | শব্দ: for (final m in menu.where((m) => m['category'] == c))। | না লিখলে: ক্যাটাগরির নিচে খাবার আসবে না। | পরিবর্তন: শুধু হেডিং দেখাবে।
              for (final m in menu.where((m) => m['category'] == c))
                // কাজ: খাবারের নাম, দাম/স্টক এবং যোগ-বিয়োগ বাটন দেখায়। | শব্দ: ListTile(...)। | না লিখলে: খাবারের কার্ড দেখাবে না। | পরিবর্তন: মেনু খালি থাকবে।
                ListTile(
                  // কাজ: খাবারের নাম দেখায়। | শব্দ: title: Text(m['name'])। | না লিখলে: নাম দেখাবে না। | পরিবর্তন: নামের স্টাইল বদলাতে style দেওয়া যায়।
                  title: Text(m['name']),
                  // কাজ: available == 1 হলে দাম, নাহলে 'Sold out' দেখায়। | শব্দ: subtitle, m['available'] == 1 ? taka(...) : 'Sold out'। | না লিখলে: দাম বা স্টক শেষ কিনা বোঝা যাবে না। | পরিবর্তন: 'Sold out' বদলে 'স্টক শেষ' করলে বাংলায় দেখাবে।
                  subtitle: Text(m['available'] == 1 ? taka(m['price']) : 'Sold out'),
                  // কাজ: খাবার না থাকলে পুরো সারিটি ধূসর/ডিসেবল দেখায়। | শব্দ: enabled: m['available'] == 1। | না লিখলে: শেষ হওয়া খাবারও উজ্জ্বল দেখাবে। | পরিবর্তন: true রাখলে সবসময় সক্রিয় দেখাবে।
                  enabled: m['available'] == 1,
                  // কাজ: ডানপাশে মাইনাস, সংখ্যা ও প্লাস বাটন পাশাপাশি রাখে। | শব্দ: trailing: Row(mainAxisSize: MainAxisSize.min)। | না লিখলে: পরিমাণ বাড়ানো-কমানোর বাটন থাকবে না। | পরিবর্তন: mainAxisSize.min না দিলে Row পুরো জায়গা নিয়ে এরর দেবে।
                  trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                    // কাজ: কার্টে অন্তত ১টি থাকলে মাইনাস বাটন ও পরিমাণ দেখায়। | শব্দ: if ((cart[m['id']] ?? 0) > 0) ...[। | না লিখলে: সবসময় ০ এবং মাইনাস বাটন দেখাবে। | পরিবর্তন: ইউআই অপ্রয়োজনীয়ভাবে ভরাট দেখাত।
                    if ((cart[m['id']] ?? 0) > 0) ...[
                      // কাজ: কার্ট থেকে ১টি কমানোর বাটন। | শব্দ: IconButton, Icons.remove_circle_outline, setState। | না লিখলে: ভুল করে নেওয়া খাবার কমানো যাবে না। | পরিবর্তন: আইকন বা রঙ বদলালে বাটনের লুক বদলাবে।
                      IconButton(icon: const Icon(Icons.remove_circle_outline), onPressed: () => setState(() => cart[m['id']] = cart[m['id']]! - 1)),
                      // কাজ: ওই খাবার কয়টি নেওয়া হয়েছে তার সংখ্যা দেখায়। | শব্দ: Text('${cart[m['id']]}')। | না লিখলে: কয়টি নেওয়া হয়েছে দেখাবে না। | পরিবর্তন: ফন্ট বড় করলে সংখ্যাটি স্পষ্ট দেখাবে।
                      Text('${cart[m['id']]}'),
                    ],
                    // কাজ: কার্টে ১টি যোগ করার কমলা প্লাস বাটন (Sold out হলে নিষ্ক্রিয়)। | শব্দ: IconButton, Icons.add_circle, Colors.deepOrange। | না লিখলে: কার্টে খাবার যোগ করা যাবে না। | পরিবর্তন: রঙ বদলালে প্লাস বাটনের রঙ বদলাবে।
                    IconButton(icon: const Icon(Icons.add_circle, color: Colors.deepOrange), onPressed: m['available'] == 1 ? () => setState(() => cart[m['id']] = (cart[m['id']] ?? 0) + 1) : null),
                  ]),
                ),
            ],
          ]),
        ),
      ),
      // কাজ: কার্টে অন্তত ১টি খাবার থাকলে নিচে Order বাটন দেখায়। | শব্দ: if (count > 0)। | না লিখলে: সবসময় ০ টাকার Order বাটন দেখাবে। | পরিবর্তন: কার্ট খালি থাকলেও বাটন থাকবে।
      if (count > 0)
        // কাজ: ফোনের নিচের নেভিগেশন বারের উপরে নিরাপদ জায়গায় বাটন বসায়। | শব্দ: SafeArea, Padding(all: 12), SizedBox(width: double.infinity), FilledButton। | না লিখলে: Order বাটন থাকবে না, অর্ডার করা যাবে না। | পরিবর্তন: 'Order • ...' বদলে 'Confirm Order' লিখলে বাটনের লেখা বদলাবে।
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: SizedBox(width: double.infinity, child: FilledButton(onPressed: checkout, child: Text('Order • ${taka(total)}'))),
          ),
        ),
    ]);
  }
}

// কাজ: সার্ভারের ইংরেজি স্ট্যাটাস কোডকে স্ক্রিনে দেখানোর সুন্দর লেবেলে ম্যাপ করে। | শব্দ: const statusLabel = {...} (ম্যাপ)। | না লিখলে: স্ক্রিনে 'awaiting_payment'-এর মতো কাঁচা টেক্সট দেখাত। | পরিবর্তন: মানগুলো বাংলায় লিখলে অর্ডার কার্ডে বাংলা স্ট্যাটাস দেখাবে।
const statusLabel = {
  'awaiting_payment': 'Pay Cash',
  'placed': 'Placed',
  'preparing': 'Preparing',
  'ready': 'READY',
  'delivered': 'Delivered',
};

// কাজ: স্টুডেন্টের নিজের অর্ডার, পিন কোড ও QR কোড দেখানোর ট্যাব। | শব্দ: class MyOrdersTab extends StatefulWidget। | না লিখলে: Orders ট্যাবে কিছু থাকবে না। | পরিবর্তন: স্টুডেন্ট অর্ডার বা QR দেখতে পারবে না।
class MyOrdersTab extends StatefulWidget {
  // কাজ: কনস্ট্রাক্টর। | শব্দ: const MyOrdersTab({super.key})। | না লিখলে: const হিসেবে ব্যবহার করা যাবে না। | পরিবর্তন: দৃশ্যমান পরিবর্তন নেই।
  const MyOrdersTab({super.key});
  // কাজ: স্টেট তৈরি করে। | শব্দ: createState()。 | না লিখলে: কম্পাইল এরর। | পরিবর্তন: কাজ করবে না।
  @override
  State<MyOrdersTab> createState() => _MyOrdersTabState();
}

// কাজ: Poller ব্যবহার করে প্রতি ৩ সেকেন্ডে অর্ডার আপডেট আনে এবং খাবার রেডি হলে জানায়। | শব্দ: class _MyOrdersTabState extends State<MyOrdersTab> with Poller। | না লিখলে: অর্ডারের লাইভ স্ট্যাটাস ও টোস্ট পাওয়া যাবে না। | পরিবর্তন: খাবার রেডি হলেও স্ক্রিন অটো আপডেট হবে না।
class _MyOrdersTabState extends State<MyOrdersTab> with Poller {
  // কাজ: স্টুডেন্টের অর্ডারগুলোর তালিকা। | শব্দ: List orders = []। | না লিখলে: অর্ডার রাখা যাবে না। | পরিবর্তন: তালিকা দেখানো যাবে না।
  List orders = [];
  // কাজ: আগেরবার কোন অর্ডারগুলো ready ছিল তার ID মনে রাখে যাতে নতুন করে ready হলে টোস্ট দেয়। | শব্দ: String? prevReadyKey। | না লিখলে: প্রতি ৩ সেকেন্ডে বারবার 'Order READY' পপআপ আসত। | পরিবর্তন: পপআপ একবারের বদলে বারবার বিরক্ত করবে।
  String? prevReadyKey;

  // কাজ: ট্যাব খুললে পোলিং শুরু করে। | শব্দ: @override, void initState(), startPolling(load)। | না লিখলে: অর্ডার লোডই হবে না। | পরিবর্তন: 'No orders' দেখাবে।
  @override
  void initState() {
    super.initState();
    startPolling(load);
  }

  // কাজ: সার্ভার থেকে নিজের অর্ডার আনে এবং নতুন কোনো অর্ডার READY হলে টোস্ট দেখায়। | শব্দ: Future<void> load() async। | না লিখলে: অর্ডার তালিকা আপডেট হবে না। | পরিবর্তন: নতুন স্ট্যাটাস দেখা যাবে না।
  Future<void> load() async {
    try {
      // কাজ: GET /orders/mine কল করে অর্ডার তালিকা আনে। | শব্দ: await Api.call('GET', '/orders/mine')। | না লিখলে: ডেটা আসবে না। | পরিবর্তন: তালিকা খালি থাকবে।
      final o = await Api.call('GET', '/orders/mine');
      // কাজ: উইজেট না থাকলে থামে। | শব্দ: if (!mounted) return। | না লিখলে: ক্র্যাশ হতে পারে। | পরিবর্তন: নিরাপদ এক্সিট।
      if (!mounted) return;
      // কাজ: যে অর্ডারগুলোর status 'ready' তাদের ID কমা দিয়ে জোড়া দেয়। | শব্দ: where, map, join(',')। | না লিখলে: কোন অর্ডার রেডি হলো তা তুলনা করা যাবে না। | পরিবর্তন: রেডি নোটিফিকেশন কাজ করবে না।
      final ready = (o as List).where((x) => x['status'] == 'ready').map((x) => x['id']).join(',');
      // কাজ: নতুন কোনো অর্ডার ready হলে নিচে 'Order READY' টোস্ট দেখায়। | শব্দ: if (prevReadyKey != null && ready != prevReadyKey && ready.isNotEmpty), toast। | না লিখলে: খাবার রেডি হলে পপআপ সতর্কবার্তা আসবে না। | পরিবর্তন: লেখা বদলালে পপআপের মেসেজ বদলাবে।
      if (prevReadyKey != null && ready != prevReadyKey && ready.isNotEmpty) toast(context, 'Order READY');
      // কাজ: বর্তমান ready তালিকা পরের তুলনার জন্য সেভ করে। | শব্দ: prevReadyKey = ready। | না লিখলে: প্রতিবারই পপআপ দেখাবে। | পরিবর্তন: বারবার টোস্ট আসবে।
      prevReadyKey = ready;
      // কাজ: নতুন অর্ডার তালিকা স্ক্রিনে দেখায়। | শব্দ: setState(() => orders = o)। | না লিখলে: ডেটা এলেও স্ক্রিন আপডেট হবে না। | পরিবর্তন: পুরোনো তথ্যই থেকে যাবে।
      setState(() => orders = o);
    } catch (_) {}
  }

  // কাজ: অর্ডার খালি থাকলে 'No orders', নাহলে প্রতিটি অর্ডারের কার্ড (টোকেন, আইটেম, কোড/QR) দেখায়। | শব্দ: @override, Widget build। | না লিখলে: পেজ রেন্ডার হবে না। | পরিবর্তন: খালি থাকবে।
  @override
  Widget build(BuildContext context) {
    // কাজ: কোনো অর্ডার না থাকলে মাঝখানে 'No orders' দেখায়। | শব্দ: if (orders.isEmpty) return Center(child: Text('No orders'))। | না লিখলে: অর্ডার না থাকলে সাদা ফাঁকা স্ক্রিন দেখাত। | পরিবর্তন: লেখা বদলালে খালি অবস্থার বার্তা বদলাবে।
    if (orders.isEmpty) return const Center(child: Text('No orders'));
    // কাজ: অর্ডারগুলোর স্ক্রলযোগ্য তালিকা দেখায়। | শব্দ: return ListView(padding: const EdgeInsets.all(12), children: [...])। | না লিখলে: একাধিক অর্ডার স্ক্রল করা যাবে না। | পরিবর্তন: নিচের অর্ডার কেটে যাবে।
    return ListView(padding: const EdgeInsets.all(12), children: [
      for (final o in orders)
        // কাজ: প্রতিটি অর্ডারের কার্ড; status 'ready' হলে হালকা সবুজ রঙের হয়। | শব্দ: Card, color: o['status'] == 'ready' ? Colors.green.shade100 : null। | না লিখলে: কার্ডের বক্স ফ্রেম থাকবে না। | পরিবর্তন: সবুজ রঙ বদলে অন্য রঙ দিলে রেডি অর্ডার সেই রঙে দেখাবে।
        Card(
          color: o['status'] == 'ready' ? Colors.green.shade100 : null,
          child: Padding(
            padding: const EdgeInsets.all(16),
            // কাজ: কার্ডের ভেতরের তথ্য উপর-নিচ বাম দিক ঘেঁষে সাজায়। | শব্দ: Column(crossAxisAlignment: CrossAxisAlignment.start)。 | না লিখলে: লেখাগুলো মাঝখানে ছড়িয়ে থাকত। | পরিবর্তন: start বদলে center দিলে সব লেখা মাঝখানে চলে যাবে।
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              // কাজ: বামদিকে বড় টোকেন নম্বর (#) ও ডানদিকে স্ট্যাটাস দেখায়। | শব্দ: Row, Text('#${o['token_no']}'), Spacer(), Text(statusLabel[...])। | না লিখলে: টোকেন ও স্ট্যাটাস দেখাবে না। | পরিবর্তন: fontSize বাড়ালে টোকেন নম্বর আরও বড় দেখাবে।
              Row(children: [
                Text('#${o['token_no']}', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const Spacer(),
                Text(statusLabel[o['status']] ?? o['status'], style: const TextStyle(fontWeight: FontWeight.w600)),
              ]),
              // কাজ: হেডার ও আইটেমের মাঝে একটি পাতলা দাগ টানে। | শব্দ: const Divider()। | না লিখলে: টোকেন ও খাবারের মাঝে দাগ থাকবে না। | পরিবর্তন: দাগ না থাকলে একটু কম গোছানো লাগবে।
              const Divider(),
              // কাজ: অর্ডারের প্রতিটি খাবারের পরিমাণ, নাম ও দাম দেখায়। | শব্দ: for (final i in o['items']) Text(...)। | না লিখলে: অর্ডারে কী খাবার আছে দেখাবে না। | পরিবর্তন: ফরম্যাট বদলালে লেখা সেই অনুযায়ী দেখাবে।
              for (final i in o['items']) Text('${i['qty']} × ${i['name']}   ${taka(i['price'] * i['qty'])}'),
              // কাজ: ৪ পিক্সেল ফাঁকা। | শব্দ: const SizedBox(height: 4)। | না লিখলে: মোট টাকার লেখা লেগে থাকবে। | পরিবর্তন: গ্যাপ বদলাবে।
              const SizedBox(height: 4),
              // কাজ: মোট বিল মোটা লেখায় দেখায়। | শব্দ: Text('Total ${taka(o['total'])}', fontWeight: FontWeight.bold)। | না লিখলে: মোট কত টাকা বিল তা দেখাবে না। | পরিবর্তন: 'Total' বদলে 'মোট' করলে বাংলায় দেখাবে।
              Text('Total ${taka(o['total'])}', style: const TextStyle(fontWeight: FontWeight.bold)),
              // কাজ: পেমেন্ট বাকি থাকলে (!o['paid']) মাঝখানে বড় ক্যাশ কোড দেখায়। | শব্দ: if (!o['paid']) ...[, letterSpacing: 6, fontSize: 32। | না লিখলে: কাউন্টারে বলার ক্যাশ কোড দেখাবে না। | পরিবর্তন: letterSpacing কমালে অক্ষরগুলো কাছাকাছি আসবে।
              if (!o['paid']) ...[
                const SizedBox(height: 12),
                Center(child: Text(o['code'], style: const TextStyle(fontSize: 32, letterSpacing: 6, fontWeight: FontWeight.bold))),
              ],
              // কাজ: পেমেন্ট হয়ে গেলে এবং QR টোকেন থাকলে মাঝখানে QR কোড ছবি দেখায়। | শব্দ: if (o['qr'] != null) ...[, QrImageView, size: 180, backgroundColor: Colors.white। | না লিখলে: স্ক্যান করার QR কোড দেখাবে না। | পরিবর্তন: size: 220 দিলে QR কোড আরও বড় হয়ে দেখাবে।
              if (o['qr'] != null) ...[
                const SizedBox(height: 12),
                Center(child: QrImageView(data: o['qr'], size: 180, backgroundColor: Colors.white)),
              ],
            ]),
          ),
        ),
    ]);
  }
}

// ───────────────────────── Admin ─────────────────────────
// কাজ: অ্যাডমিনের মূল হোম স্ক্রিন (Orders, Menu, Sales ৩টি ট্যাব সহ)। | শব্দ: class AdminHome extends StatefulWidget। | না লিখলে: অ্যাডমিন ড্যাশবোর্ড থাকবে না। | পরিবর্তন: অ্যাডমিন লগইন করলে যাওয়ার পেজ থাকবে না।
class AdminHome extends StatefulWidget {
  // কাজ: কনস্ট্রাক্টর। | শব্দ: const AdminHome({super.key})। | না লিখলে: const হিসেবে ব্যবহার করা যাবে না। | পরিবর্তন: দৃশ্যমান পরিবর্তন নেই।
  const AdminHome({super.key});
  // কাজ: স্টেট তৈরি করে। | শব্দ: createState()。 | না লিখলে: কম্পাইল এরর। | পরিবর্তন: কাজ করবে না।
  @override
  State<AdminHome> createState() => _AdminHomeState();
}

// কাজ: অ্যাডমিনের সক্রিয় ট্যাব নিয়ন্ত্রণ করে। | শব্দ: class _AdminHomeState extends State<AdminHome>। | না লিখলে: ৩টি ট্যাবের মধ্যে যাওয়া যাবে না। | পরিবর্তন: ট্যাব সুইচ হবে না।
class _AdminHomeState extends State<AdminHome> {
  // কাজ: বর্তমান ট্যাব ইনডেক্স (0=Orders, 1=Menu, 2=Sales)। | শব্দ: int tab = 0। | না লিখলে: কোন ট্যাব দেখাবে জানা যাবে না। | পরিবর্তন: tab = 1 দিলে প্রথমেই Menu ট্যাব খুলবে।
  int tab = 0;
  // কাজ: AppBar, ট্যাব অনুযায়ী বডি এবং নিচের ৩-ট্যাবের NavigationBar তৈরি করে। | শব্দ: @override, Widget build। | না লিখলে: স্ক্রিন রেন্ডার হবে না। | পরিবর্তন: খালি থাকবে।
  @override
  Widget build(BuildContext context) => Scaffold(
        // কাজ: 'E-Cafetaria Admin' শিরোনামের AppBar দেখায়। | শব্দ: appBar: bar(context, 'E-Cafetaria Admin')। | না লিখলে: উপরের বার ও লগআউট বাটন থাকবে না। | পরিবর্তন: নাম বদলালে উপরের হেডার বদলাবে।
        appBar: bar(context, 'E-Cafetaria Admin'),
        // কাজ: tab-এর মান অনুযায়ী Orders, Menu বা Sales পেজ দেখায়। | শব্দ: switch (tab) { 0 => ..., 1 => ..., _ => ... }। | না লিখলে: ট্যাবের কনটেন্ট দেখাবে না। | পরিবর্তন: অর্ডার বদলালে ট্যাবের পেজ পাল্টে যাবে।
        body: switch (tab) {
          0 => const AdminOrdersTab(),
          1 => const AdminMenuTab(),
          _ => const AdminSalesTab(),
        },
        // কাজ: নিচে ৩টি ট্যাবসহ NavigationBar দেখায়। | শব্দ: bottomNavigationBar: NavigationBar(...)। | না লিখলে: অ্যাডমিন অন্য ট্যাবে যেতে পারবে না। | পরিবর্তন: নিচের বার থাকবে না।
        bottomNavigationBar: NavigationBar(
          // কাজ: সক্রিয় ট্যাব হাইলাইট করে। | শব্দ: selectedIndex: tab। | না লিখলে: ভুল ট্যাব সিলেক্ট দেখাবে। | পরিবর্তন: হাইলাইট সরবে না।
          selectedIndex: tab,
          // কাজ: ট্যাবে চাপলে tab আপডেট করে। | শব্দ: onDestinationSelected: (i) => setState(() => tab = i)। | না লিখলে: ট্যাব ক্লিকে কাজ হবে না। | পরিবর্তন: পেজ বদলাবে না।
          onDestinationSelected: (i) => setState(() => tab = i),
          // কাজ: ৩টি ট্যাবের আইকন ও নাম। | শব্দ: destinations: const [...]। | না লিখলে: আইটেম না থাকায় এরর হবে। | পরিবর্তন: label বা icon বদলালে নিচের ট্যাব বার বদলাবে।
          destinations: const [
            NavigationDestination(icon: Icon(Icons.list_alt), label: 'Orders'),
            NavigationDestination(icon: Icon(Icons.restaurant_menu), label: 'Menu'),
            NavigationDestination(icon: Icon(Icons.bar_chart), label: 'Sales'),
          ],
        ),
      );
}

// কাজ: অ্যাডমিনের অর্ডার পরিচালনা, ক্যাশ কনফার্ম, স্ট্যাটাস বদল ও QR স্ক্যান করার ট্যাব। | শব্দ: class AdminOrdersTab extends StatefulWidget। | না লিখলে: অ্যাডমিন অর্ডার দেখতে বা ডেলিভার করতে পারবে না। | পরিবর্তন: Orders ট্যাব থাকবে না।
class AdminOrdersTab extends StatefulWidget {
  // কাজ: কনস্ট্রাক্টর। | শব্দ: const AdminOrdersTab({super.key})। | না লিখলে: const হিসেবে ব্যবহার করা যাবে না। | পরিবর্তন: দৃশ্যমান পরিবর্তন নেই।
  const AdminOrdersTab({super.key});
  // কাজ: স্টেট তৈরি করে। | শব্দ: createState()。 | না লিখলে: কম্পাইল এরর। | পরিবর্তন: কাজ করবে না।
  @override
  State<AdminOrdersTab> createState() => _AdminOrdersTabState();
}

// কাজ: Poller দিয়ে প্রতি ৩ সেকেন্ডে সক্রিয় অর্ডার লোড করে এবং স্ক্যান/স্ট্যাটাস অ্যাকশন চালায়। | শব্দ: class _AdminOrdersTabState extends State<AdminOrdersTab> with Poller। | না লিখলে: লাইভ অর্ডার তালিকা আসবে না। | পরিবর্তন: নতুন অর্ডার নিজে থেকে দেখাবে না।
class _AdminOrdersTabState extends State<AdminOrdersTab> with Poller {
  // কাজ: সক্রিয় অর্ডারের তালিকা। | শব্দ: List orders = []। | না লিখলে: অর্ডার রাখার জায়গা থাকবে না। | পরিবর্তন: তালিকা খালি থাকবে।
  List orders = [];

  // কাজ: ট্যাব চালু হলে প্রতি ৩ সেকেন্ডে load() চালায়। | শব্দ: @override, void initState(), startPolling(load, secs: 3)। | না লিখলে: অর্ডার লোড হবে না। | পরিবর্তন: secs: 5 দিলে ৫ সেকেন্ড পরপর রিফ্রেশ হবে।
  @override
  void initState() {
    super.initState();
    startPolling(load, secs: 3);
  }

  // কাজ: GET /admin/orders থেকে সক্রিয় অর্ডারগুলো আনে। | শব্দ: Future<void> load() async, Api.call। | না লিখলে: অর্ডার তালিকা আসবে না। | পরিবর্তন: স্ক্রিন খালি থাকবে।
  Future<void> load() async {
    try {
      final q = await Api.call('GET', '/admin/orders');
      if (mounted) setState(() => orders = q);
    } catch (_) {}
  }

  // কাজ: স্টুডেন্ট কাউন্টারে ক্যাশ টাকা দিলে অর্ডারটি paid হিসেবে কনফার্ম করে। | শব্দ: Future<void> confirmCash(int id) async, POST /admin/pay/$id। | না লিখলে: ক্যাশ পেমেন্ট কনফার্ম করা যাবে না। | পরিবর্তন: অর্ডার awaiting_payment-এ আটকে থাকবে।
  Future<void> confirmCash(int id) async {
    try {
      await Api.call('POST', '/admin/pay/$id');
      load();
    } catch (e) {
      if (mounted) toast(context, '$e');
    }
  }

  // কাজ: অর্ডারের স্ট্যাটাস 'preparing' বা 'ready'-তে পরিবর্তন করে। | শব্দ: Future<void> setStatus(int id, String s) async, POST /admin/status/$id। | না লিখলে: রান্না শুরু বা খাবার রেডি মার্ক করা যাবে না। | পরিবর্তন: স্টুডেন্ট 'Order READY' আপডেট পাবে না।
  Future<void> setStatus(int id, String s) async {
    try {
      await Api.call('POST', '/admin/status/$id', {'status': s});
      load();
    } catch (e) {
      if (mounted) toast(context, '$e');
    }
  }

  // কাজ: ScanPage খুলে QR স্ক্যান করে, সার্ভারে রিডিম করে এবং ফলাফলের পপআপ দেখায়। | শব্দ: Future<void> scan() async। | না লিখলে: Scan QR বাটন কাজ করবে না। | পরিবর্তন: টোকেন ভেরিফাই করা যাবে না।
  Future<void> scan() async {
    // কাজ: ScanPage-এ গিয়ে স্ক্যান করা QR টেক্সট ফেরত আনে। | শব্দ: await Navigator.push<String>(..., ScanPage())। | না লিখলে: ক্যামেরা স্ক্যানার খুলবে না। | পরিবর্তন: QR পড়া যাবে না।
    final qr = await Navigator.push<String>(context, MaterialPageRoute(builder: (_) => const ScanPage()));
    // কাজ: স্ক্যান না করে ফিরে এলে বা পেজ বন্ধ হলে থামে। | শব্দ: if (qr == null || !mounted) return। | না লিখলে: নাল QR সার্ভারে চলে যাবে। | পরিবর্তন: অকারণ Rejected পপআপ দেখাত।
    if (qr == null || !mounted) return;
    // কাজ: পপআপের টাইটেল, বিবরণ ও সফল/ব্যর্থ ফ্ল্যাগ ডিক্লেয়ার করে। | শব্দ: String title, body; bool good;। | না লিখলে: ডায়ালগে দেখানোর ভ্যারিয়েবল থাকবে না। | পরিবর্তন: কম্পাইল এরর।
    String title, body;
    bool good;
    try {
      // কাজ: POST /redeem কল করে QR ভেরিফাই ও ডেলিভারি কনফার্ম করে। | শব্দ: final o = await Api.call('POST', '/redeem', {'qr': qr})। | না লিখলে: QR বৈধ কিনা যাচাই হবে না। | পরিবর্তন: ডেলিভারি মার্ক হবে না।
      final o = await Api.call('POST', '/redeem', {'qr': qr});
      // কাজ: সফল হলে টোকেন নম্বর ও খাবারের তালিকা প্রস্তুত করে। | শব্দ: title = 'Token #${o['token_no']}', body = ..., good = true। | না লিখলে: কী খাবার দিতে হবে ডায়ালগে দেখাবে না। | পরিবর্তন: শুধু টোকেন বা খাবারের নাম বদলে দেখানো যেত।
      title = 'Token #${o['token_no']}';
      body = (o['items'] as List).map((i) => '${i['qty']} × ${i['name']}').join('\n');
      good = true;
    } catch (e) {
      // কাজ: QR অবৈধ বা আগে ব্যবহৃত হলে 'Rejected' ও কারণ সেট করে। | শব্দ: title = 'Rejected', body = '$e', good = false। | না লিখলে: ভুল QR স্ক্যান করলে ক্র্যাশ বা নীরব থাকত। | পরিবর্তন: 'Rejected' বদলে 'বাতিল' করলে বাংলায় দেখাবে।
      title = 'Rejected';
      body = '$e';
      good = false;
    }
    // কাজ: উইজেট না থাকলে থামে। | শব্দ: if (!mounted) return। | না লিখলে: ডায়ালগ দেখাতে গিয়ে এরর হতে পারে। | পরিবর্তন: নিরাপদ এক্সিট।
    if (!mounted) return;
    // কাজ: ডেলিভার হওয়া অর্ডার তালিকা থেকে সরাতে রিলোড করে। | শব্দ: load()। | না লিখলে: স্ক্যান করা অর্ডারটি স্ক্রিনে থেকেই যেত। | পরিবর্তন: তালিকা রিফ্রেশ হবে।
    load();
    // কাজ: সবুজ টিক বা লাল ক্রস আইকনসহ স্ক্যানের ফলাফল ডায়ালগ দেখায়। | শব্দ: showDialog, AlertDialog, Icons.check_circle, Icons.cancel। | না লিখলে: স্ক্যান সফল হলো নাকি ব্যর্থ হলো অ্যাডমিন দেখবে না। | পরিবর্তন: রঙ বা আইকন সাইজ বদলালে ডায়ালগের লুক বদলাবে।
    showDialog(
      context: context,
      builder: (d) => AlertDialog(
        icon: Icon(good ? Icons.check_circle : Icons.cancel, color: good ? Colors.green : Colors.red, size: 52),
        title: Text(title),
        content: Text(body),
        actions: [TextButton(onPressed: () => Navigator.pop(d), child: const Text('OK'))],
      ),
    );
  }

  // কাজ: অর্ডার কার্ডের তালিকা ও নিচে ডানদিকে ভাসমান Scan QR বাটন তৈরি করে। | শব্দ: @override, Widget build। | না লিখলে: অর্ডার স্ক্রিন রেন্ডার হবে না। | পরিবর্তন: খালি থাকবে।
  @override
  Widget build(BuildContext context) => Scaffold(
        // কাজ: ভাসমান 'Scan QR' বাটন যা চাপলে scan() শুরু করে। | শব্দ: floatingActionButton: FloatingActionButton.extended, Icons.qr_code_scanner। | না লিখলে: অ্যাডমিন স্ক্যানার খুলতে পারবে না। | পরিবর্তন: label বদলালে বাটনের লেখা বদলাবে।
        floatingActionButton: FloatingActionButton.extended(onPressed: scan, icon: const Icon(Icons.qr_code_scanner), label: const Text('Scan QR')),
        // কাজ: অর্ডার না থাকলে 'No active orders', নাহলে প্রতিটি অর্ডারের কার্ড দেখায়। | শব্দ: body: orders.isEmpty ? ... : ListView(...)। | না লিখলে: অর্ডার দেখাবে না। | পরিবর্তন: bottom: 90 প্যাডিং না দিলে শেষ কার্ডটি Scan QR বাটনের নিচে ঢাকা পড়ত।
        body: orders.isEmpty
            ? const Center(child: Text('No active orders'))
            : ListView(padding: const EdgeInsets.fromLTRB(12, 12, 12, 90), children: [
                for (final o in orders)
                  // কাজ: অর্ডার কার্ড; ready হলে হালকা সবুজ রঙ। | শব্দ: Card, Colors.green.shade100। | না লিখলে: কার্ডের বক্স থাকবে না। | পরিবর্তন: রঙ বদলালে কার্ডের ব্যাকগ্রাউন্ড বদলাবে।
                  Card(
                    color: o['status'] == 'ready' ? Colors.green.shade100 : null,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        // কাজ: বামে টোকেন নম্বর ও ডানে স্ট্যাটাস অথবা 'CASH কোড' দেখায়। | শব্দ: Row, Text('#${o['token_no']}'), Spacer(), o['paid'] ? ... : 'CASH ${o['code']}'। | না লিখলে: টোকেন ও ক্যাশ কোড দেখাবে না। | পরিবর্তন: 'CASH' বদলে 'নগদ' লিখলে ক্যাশ কোডের পাশে বাংলা দেখাবে।
                        Row(children: [
                          Text('#${o['token_no']}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          const Spacer(),
                          Text(o['paid'] ? o['status'].toString().toUpperCase() : 'CASH ${o['code']}'),
                        ]),
                        // কাজ: ৬ পিক্সেল ফাঁকা। | শব্দ: const SizedBox(height: 6)। | না লিখলে: হেডার ও আইটেম লেগে থাকবে। | পরিবর্তন: গ্যাপ বদলাবে।
                        const SizedBox(height: 6),
                        // কাজ: অর্ডারের প্রতিটি খাবারের পরিমাণ ও নাম দেখায়। | শব্দ: for (final i in o['items']) Text(...)। | না লিখলে: কী খাবার রান্না করতে হবে দেখাবে না। | পরিবর্তন: স্টাইল বদলালে লেখার সাইজ বদলাবে।
                        for (final i in o['items']) Text('${i['qty']} × ${i['name']}'),
                        // কাজ: ৮ পিক্সেল ফাঁকা। | শব্দ: const SizedBox(height: 8)। | না লিখলে: বাটনগুলো লেখার সাথে লেগে থাকবে। | পরিবর্তন: গ্যাপ বদলাবে।
                        const SizedBox(height: 8),
                        // কাজ: অর্ডারের অবস্থা অনুযায়ী Confirm, Preparing ও Ready বাটন দেখায়। | শব্দ: Row(children: [...])। | না লিখলে: অ্যাডমিন কোনো অ্যাকশন নিতে পারবে না। | পরিবর্তন: বাটনের লেখা বদলালে অ্যাকশন বাটনের টেক্সট বদলাবে।
                        Row(children: [
                          // কাজ: পেমেন্ট বাকি থাকলে 'Confirm ৳...' বাটন দেখায়। | শব্দ: if (!o['paid']), FilledButton, confirmCash(o['id'])। | না লিখলে: ক্যাশ কনফার্ম বাটন থাকবে না। | পরিবর্তন: ক্যাশ অর্ডার এগোবে না।
                          if (!o['paid'])
                            FilledButton(onPressed: () => confirmCash(o['id']), child: Text('Confirm ${taka(o['total'])}')),
                          // কাজ: পেমেন্ট হয়ে থাকলে এবং status 'placed' হলে 'Preparing' বাটন দেখায়। | শব্দ: if (o['paid'] && o['status'] == 'placed') ...[, FilledButton.tonal। | না লিখলে: Preparing ধাপে নেওয়া যাবে না। | পরিবর্তন: সরাসরি Ready-তে নিতে হবে।
                          if (o['paid'] && o['status'] == 'placed') ...[
                            FilledButton.tonal(onPressed: () => setStatus(o['id'], 'preparing'), child: const Text('Preparing')),
                            const SizedBox(width: 8),
                          ],
                          // কাজ: পেমেন্ট হয়ে থাকলে এবং এখনো ready না হলে 'Ready' বাটন দেখায়। | শব্দ: if (o['paid'] && o['status'] != 'ready'), FilledButton। | না লিখলে: খাবার রেডি হিসেবে মার্ক করা যাবে না। | পরিবর্তন: স্টুডেন্টের কাছে READY নোটিফিকেশন যাবে না।
                          if (o['paid'] && o['status'] != 'ready')
                            FilledButton(onPressed: () => setStatus(o['id'], 'ready'), child: const Text('Ready')),
                        ]),
                      ]),
                    ),
                  ),
              ]),
      );
}

// কাজ: ক্যামেরা দিয়ে QR কোড স্ক্যান করার পূর্ণ-স্ক্রিন পেজ। | শব্দ: class ScanPage extends StatefulWidget। | না লিখলে: QR স্ক্যানার স্ক্রিন থাকবে না। | পরিবর্তন: Scan QR বাটনে এরর হবে।
class ScanPage extends StatefulWidget {
  // কাজ: কনস্ট্রাক্টর। | শব্দ: const ScanPage({super.key})। | না লিখলে: const হিসেবে ব্যবহার করা যাবে না। | পরিবর্তন: দৃশ্যমান পরিবর্তন নেই।
  const ScanPage({super.key});
  // কাজ: স্টেট তৈরি করে। | শব্দ: createState()。 | না লিখলে: কম্পাইল এরর। | পরিবর্তন: কাজ করবে না।
  @override
  State<ScanPage> createState() => _ScanPageState();
}

// কাজ: একবার QR পাওয়ার পর ডাবল-পপ আটকানোর স্টেট রাখে। | শব্দ: class _ScanPageState extends State<ScanPage>। | না লিখলে: স্ক্যানার কন্ট্রোল করা যাবে না। | পরিবর্তন: কাজ করবে না।
class _ScanPageState extends State<ScanPage> {
  // কাজ: একবার স্ক্যান হয়ে গেলে দ্বিতীয়বার যেন Navigator.pop না চলে সেজন্য ফ্ল্যাগ। | শব্দ: bool done = false। | না লিখলে: ক্যামেরার প্রতি ফ্রেমে বারবার pop হয়ে অ্যাপ ক্র্যাশ করতে পারত। | পরিবর্তন: true রাখলে স্ক্যান করলেও কাজ করবে না।
  bool done = false;
  // কাজ: উপরের বার ও ক্যামেরা স্ক্যানার ভিউ তৈরি করে। | শব্দ: @override, Widget build। | না লিখলে: ক্যামেরা দেখাবে না। | পরিবর্তন: স্ক্রিন খালি থাকবে।
  @override
  Widget build(BuildContext context) => Scaffold(
        // কাজ: 'Scan QR' শিরোনামের AppBar দেখায়। | শব্দ: appBar: AppBar(title: const Text('Scan QR'))। | না লিখলে: ব্যাক বাটন ও শিরোনাম থাকবে না। | পরিবর্তন: টাইটেল বদলালে উপরের লেখা বদলাবে।
        appBar: AppBar(title: const Text('Scan QR')),
        // কাজ: ফোনের ক্যামেরা চালু করে QR কোড শনাক্ত হওয়ার অপেক্ষা করে। | শব্দ: body: MobileScanner(onDetect: (cap) {...})। | না লিখলে: ক্যামেরা খুলবে না। | পরিবর্তন: স্ক্যান করা যাবে না।
        body: MobileScanner(
          onDetect: (cap) {
            // কাজ: শনাক্ত হওয়া প্রথম বারকোডের টেক্সট মান বের করে। | শব্দ: cap.barcodes.firstOrNull?.rawValue। | না লিখলে: QR-এর ভেতরের টেক্সট পাওয়া যাবে না। | পরিবর্তন: সার্ভারে পাঠানোর মতো ডেটা থাকবে না।
            final v = cap.barcodes.firstOrNull?.rawValue;
            // কাজ: মান পাওয়া গেলে এবং আগে পপ না হয়ে থাকলে done = true করে মানসহ আগের পেজে ফেরে। | শব্দ: if (v != null && !done), Navigator.pop(context, v)। | না লিখলে: স্ক্যান করার পরও ক্যামেরা খোলাই থাকবে। | পরিবর্তন: আগের পেজে QR মান যাবে না।
            if (v != null && !done) {
              done = true;
              Navigator.pop(context, v);
            }
          },
        ),
      );
}

// কাজ: অ্যাডমিনের মেনু আইটেম যোগ, এডিট, ডিলিট ও চালু/বন্ধ করার ট্যাব। | শব্দ: class AdminMenuTab extends StatefulWidget। | না লিখলে: অ্যাডমিন মেনু পরিচালনা করতে পারবে না। | পরিবর্তন: Menu ট্যাব থাকবে না।
class AdminMenuTab extends StatefulWidget {
  // কাজ: কনস্ট্রাক্টর। | শব্দ: const AdminMenuTab({super.key})। | না লিখলে: const হিসেবে ব্যবহার করা যাবে না। | পরিবর্তন: দৃশ্যমান পরিবর্তন নেই।
  const AdminMenuTab({super.key});
  // কাজ: স্টেট তৈরি করে। | শব্দ: createState()。 | না লিখলে: কম্পাইল এরর। | পরিবর্তন: কাজ করবে না।
  @override
  State<AdminMenuTab> createState() => _AdminMenuTabState();
}

// কাজ: মেনু তালিকা লোড ও CRUD অপারেশন চালায়। | শব্দ: class _AdminMenuTabState extends State<AdminMenuTab>। | না লিখলে: মেনু এডিট বা টগল করা যাবে না। | পরিবর্তন: কাজ করবে না।
class _AdminMenuTabState extends State<AdminMenuTab> {
  // কাজ: সব খাবারের তালিকা। | শব্দ: List menu = []। | না লিখলে: মেনু স্টোর করা যাবে না। | পরিবর্তন: স্ক্রিন খালি থাকবে।
  List menu = [];
  // কাজ: ট্যাব খুললে মেনু লোড করে। | শব্দ: @override, void initState(), load()。 | না লিখলে: মেনু আসবে না। | পরিবর্তন: খালি দেখাবে।
  @override
  void initState() {
    super.initState();
    load();
  }

  // কাজ: GET /menu থেকে মেনু আনে। | শব্দ: Future<void> load() async, Api.call('GET', '/menu')। | না লিখলে: মেনু লোড হবে না। | পরিবর্তন: স্ক্রিনে খাবার দেখাবে না।
  Future<void> load() async {
    try {
      final m = await Api.call('GET', '/menu');
      if (mounted) setState(() => menu = m);
    } catch (_) {}
  }

  // কাজ: নতুন খাবার যোগ (item == null) অথবা আগের খাবার এডিট/ডিলিট করার ডায়ালগ দেখায়। | শব্দ: Future<void> edit([Map? item]) async। | না লিখলে: মেনু যোগ বা পরিবর্তন করা যাবে না। | পরিবর্তন: প্লাস বাটন বা আইটেমে চাপলে কিছু হবে না।
  Future<void> edit([Map? item]) async {
    // কাজ: নাম, ক্যাটাগরি (ডিফল্ট 'Meals') ও দামের ইনপুট কন্ট্রোলার তৈরি করে। | শব্দ: TextEditingController, item?['name'], ?? 'Meals'। | না লিখলে: ইনপুট বক্সে আগের লেখা আসবে না। | পরিবর্তন: 'Meals' বদলে অন্য নাম দিলে নতুন আইটেমে সেটি ডিফল্ট বসবে।
    final n = TextEditingController(text: item?['name']);
    final c = TextEditingController(text: item?['category'] ?? 'Meals');
    final p = TextEditingController(text: item?['price']?.toString());
    // কাজ: ফর্মসহ AlertDialog দেখায়। | শব্দ: await showDialog<bool>। | না লিখলে: এডিট পপআপ আসবে না। | পরিবর্তন: আইটেম এডিট করা যাবে না।
    final ok = await showDialog<bool>(
      context: context,
      builder: (d) => AlertDialog(
        // কাজ: নতুন হলে 'Add' আর এডিট হলে 'Edit' শিরোনাম দেখায়। | শব্দ: title: Text(item == null ? 'Add' : 'Edit')। | না লিখলে: ডায়ালগের শিরোনাম থাকবে না। | পরিবর্তন: লেখা বদলালে শিরোনাম বদলাবে।
        title: Text(item == null ? 'Add' : 'Edit'),
        // কাজ: নাম, ক্যাটাগরি ও দাম লেখার ৩টি বক্স দেখায়। | শব্দ: Column(mainAxisSize: MainAxisSize.min), TextField। | না লিখলে: ইনপুট ফিল্ড থাকবে না। | পরিবর্তন: mainAxisSize.min না দিলে ডায়ালগ পুরো স্ক্রিন লম্বা হয়ে যেত।
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: n, decoration: const InputDecoration(labelText: 'Name')),
          TextField(controller: c, decoration: const InputDecoration(labelText: 'Category')),
          TextField(controller: p, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Price')),
        ]),
        // কাজ: Delete (থাকলে), Cancel ও Save বাটন দেখায়। | শব্দ: actions: [...]। | না লিখলে: ডায়ালগ সেভ বা বাতিল করা যাবে না। | পরিবর্তন: বাটন থাকবে না।
        actions: [
          // কাজ: এডিট মোডে থাকলে Delete বাটন দেখায় যা চাপলে আইটেম মুছে দেয়। | শব্দ: if (item != null) TextButton, DELETE /menu/${item['id']}। | না লিখলে: মেনু থেকে খাবার মুছে ফেলা যাবে না। | পরিবর্তন: লেখা বদলালে বাটনের টেক্সট বদলাবে।
          if (item != null) TextButton(onPressed: () async { await Api.call('DELETE', '/menu/${item['id']}'); if (d.mounted) Navigator.pop(d, false); }, child: const Text('Delete')),
          // কাজ: বাতিল করে ডায়ালগ বন্ধ করে। | শব্দ: TextButton, Navigator.pop(d, false), 'Cancel'। | না লিখলে: ক্যান্সেল বাটন থাকবে না। | পরিবর্তন: লেখা বদলালে বাটনের টেক্সট বদলাবে।
          TextButton(onPressed: () => Navigator.pop(d, false), child: const Text('Cancel')),
          // কাজ: সেভ করার সম্মতি দিয়ে ডায়ালগ বন্ধ করে। | শব্দ: FilledButton, Navigator.pop(d, true), 'Save'। | না লিখলে: পরিবর্তন সেভ করা যাবে না। | পরিবর্তন: লেখা বদলালে বাটনের টেক্সট বদলাবে।
          FilledButton(onPressed: () => Navigator.pop(d, true), child: const Text('Save')),
        ],
      ),
    );
    // কাজ: Save না চাপলে বা নাম খালি হলে ডিলিট/পরিবর্তন রিফ্রেশ করে থামে। | শব্দ: if (ok != true || n.text.trim().isEmpty) return load()। | না লিখলে: খালি নামের আইটেম সেভ হতে পারত। | পরিবর্তন: ডিলিটের পরও তালিকা আপডেট নিশ্চিত করে।
    if (ok != true || n.text.trim().isEmpty) return load();
    // কাজ: সার্ভারে পাঠানোর বডি তৈরি করে। | শব্দ: final body = {...}, double.tryParse(p.text) ?? 0। | না লিখলে: API-তে পাঠানোর ডেটা থাকবে না। | পরিবর্তন: দাম সংখ্যা না হলে ডিফল্ট ০ ধরে নেবে।
    final body = {'name': n.text.trim(), 'category': c.text.trim(), 'price': double.tryParse(p.text) ?? 0, 'available': item?['available'] != 0};
    // কাজ: নতুন হলে POST /menu আর পুরোনো হলে PUT /menu/:id কল করে। | শব্দ: await (item == null ? Api.call('POST', ...) : Api.call('PUT', ...))। | না লিখলে: সার্ভারে সেভ হবে না। | পরিবর্তন: পরিবর্তনগুলো শুধু স্মৃতিতেই হারিয়ে যেত।
    await (item == null ? Api.call('POST', '/menu', body) : Api.call('PUT', '/menu/${item['id']}', body));
    // কাজ: সেভের পর নতুন তালিকা লোড করে। | শব্দ: load()। | না লিখলে: নতুন/পরিবর্তিত খাবার স্ক্রিনে দেখাবে না। | পরিবর্তন: স্ক্রিন সাথে সাথে আপডেট হবে না।
    load();
  }

  // কাজ: সুইচ টগল করে খাবারটি available নাকি Sold out তা আপডেট করে। | শব্দ: Future<void> toggle(Map m, bool v) async, PUT /menu/${m['id']}। | না লিখলে: সুইচ কাজ করবে না। | পরিবর্তন: খাবার বন্ধ বা চালু করা যাবে না।
  Future<void> toggle(Map m, bool v) async {
    await Api.call('PUT', '/menu/${m['id']}', {'name': m['name'], 'category': m['category'], 'price': m['price'], 'available': v});
    load();
  }

  // কাজ: মেনু তালিকা ও ডান কোনায় নতুন খাবার যোগ করার '+' বাটন তৈরি করে। | শব্দ: @override, Widget build। | না লিখলে: মেনু ম্যানেজমেন্ট স্ক্রিন দেখাবে না। | পরিবর্তন: খালি থাকবে।
  @override
  Widget build(BuildContext context) => Scaffold(
        // কাজ: নতুন খাবার যোগ করার ভাসমান '+' বাটন। | শব্দ: floatingActionButton: FloatingActionButton, Icons.add। | না লিখলে: নতুন খাবার যোগ করা যাবে না। | পরিবর্তন: আইকন বদলালে বাটনের প্রতীক বদলাবে।
        floatingActionButton: FloatingActionButton(onPressed: () => edit(), child: const Icon(Icons.add)),
        // কাজ: নিচে ৮০ পিক্সেল ফাঁকাসহ মেনু তালিকা দেখায় যাতে '+' বাটনে শেষ আইটেম না ঢাকে। | শব্দ: ListView(padding: EdgeInsets.only(bottom: 80))। | না লিখলে: খাবার স্ক্রল করা যাবে না। | পরিবর্তন: padding বাদ দিলে শেষ খাবারের সুইচ '+' বাটনের নিচে ঢাকা পড়বে।
        body: ListView(padding: const EdgeInsets.only(bottom: 80), children: [
          for (final m in menu)
            // কাজ: প্রতিটি খাবারের নাম, ক্যাটাগরি ও দাম এবং ডানে চালু/বন্ধ সুইচ দেখায়; চাপলে edit() খোলে। | শব্দ: ListTile, onTap: () => edit(m), Switch(value: m['available'] == 1)। | না লিখলে: মেনু আইটেম দেখাবে না। | পরিবর্তন: Switch সরালে দ্রুত স্টক অন/অফ করা যাবে না।
            ListTile(
              title: Text(m['name']),
              subtitle: Text('${m['category']} • ${taka(m['price'])}'),
              onTap: () => edit(m),
              trailing: Switch(value: m['available'] == 1, onChanged: (v) => toggle(m, v)),
            ),
        ]),
      );
}

// কাজ: অ্যাডমিনের মোট বিক্রি ও অর্ডারের সংখ্যার রিপোর্ট দেখানোর ট্যাব। | শব্দ: class AdminSalesTab extends StatefulWidget। | না লিখলে: Sales ট্যাব থাকবে না। | পরিবর্তন: বিক্রির হিসাব দেখা যাবে না।
class AdminSalesTab extends StatefulWidget {
  // কাজ: কনস্ট্রাক্টর। | শব্দ: const AdminSalesTab({super.key})। | না লিখলে: const হিসেবে ব্যবহার করা যাবে না। | পরিবর্তন: দৃশ্যমান পরিবর্তন নেই।
  const AdminSalesTab({super.key});
  // কাজ: স্টেট তৈরি করে। | শব্দ: createState()。 | না লিখলে: কম্পাইল এরর। | পরিবর্তন: কাজ করবে না।
  @override
  State<AdminSalesTab> createState() => _AdminSalesTabState();
}

// কাজ: সার্ভার থেকে সেলস রিপোর্ট এনে স্ক্রিনে দেখায়। | শব্দ: class _AdminSalesTabState extends State<AdminSalesTab>। | না লিখলে: রিপোর্ট লোড করা যাবে না। | পরিবর্তন: কাজ করবে না।
class _AdminSalesTabState extends State<AdminSalesTab> {
  // কাজ: সার্ভার থেকে আসা রিপোর্ট ম্যাপ ধরে রাখে (শুরুতে null)। | শব্দ: Map? report। | না লিখলে: রিপোর্ট রাখার ভ্যারিয়েবল থাকবে না। | পরিবর্তন: ডেটা দেখানো যাবে না।
  Map? report;
  // কাজ: ট্যাব চালু হলে রিপোর্ট লোড করে। | শব্দ: @override, void initState(), load()。 | না লিখলে: রিপোর্ট লোডই হবে না। | পরিবর্তন: সারাক্ষণ লোডিং স্পিনার ঘুরবে।
  @override
  void initState() {
    super.initState();
    load();
  }

  // কাজ: GET /admin/report থেকে আজকের/মোট বিক্রির হিসাব আনে। | শব্দ: Future<void> load() async, Api.call('GET', '/admin/report')। | না লিখলে: হিসাব আসবে না। | পরিবর্তন: স্পিনার ঘুরতেই থাকবে।
  Future<void> load() async {
    try {
      final r = await Api.call('GET', '/admin/report');
      if (mounted) setState(() => report = r);
    } catch (_) {}
  }

  // কাজ: রিপোর্ট না আসা পর্যন্ত লোডিং স্পিনার, আর এলে মোট বিক্রি, অর্ডার সংখ্যা ও ক্যাশ/অনলাইন ভাগ দেখায়। | শব্দ: @override, Widget build, Center, CircularProgressIndicator, Column। | না লিখলে: বিক্রির হিসাব স্ক্রিনে দেখাবে না। | পরিবর্তন: fontSize বাড়ালে বা বাংলা টেক্সট দিলে রিপোর্টের স্টাইল ও ভাষা বদলাবে।
  @override
  Widget build(BuildContext context) => Center(
        child: report == null
            ? const CircularProgressIndicator()
            : Column(mainAxisSize: MainAxisSize.min, children: [
                Text(taka(report!['total']), style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text('${report!['orders']} orders'),
                Text('Cash ${taka(report!['cash'])} • Online ${taka(report!['online'])}'),
              ]),
      );
}
