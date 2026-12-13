// [লাইন ১] কাজ: ফ্লাটারের Material UI উইজেট (Scaffold, TextField, FilledButton, DropdownButtonFormField) ইমপোর্ট করে।
import 'package:flutter/material.dart';
// [লাইন ২] কাজ: লগ-ইন, ওটিপি ও হল তালিকা আনার জন্য api.dart ইমপোর্ট করে।
import '../api.dart';
// [লাইন ৩] কাজ: toast(), appName হেল্পারের জন্য common.dart ইমপোর্ট করে।
import '../common.dart';
// [লাইন ৪] কাজ: অ্যাডমিন লগ-ইনের পর AdminHome স্ক্রিনে যাওয়ার জন্য ইমপোর্ট করে।
import 'admin/admin_home.dart';
// [লাইন ৫] কাজ: শিক্ষার্থী লগ-ইনের পর StudentHome স্ক্রিনে যাওয়ার জন্য ইমপোর্ট করে।
import 'student/student_home.dart';

// [লাইন ৭] কাজ: লগ-ইন, নতুন অ্যাকাউন্ট তৈরি (OTP) এবং পাসওয়ার্ড রিসেট (OTP) তিনটিই পরিচালনা করার StatefulWidget।
// না লিখলে: অ্যাপ চালু হওয়ার প্রথম স্ক্রিনই থাকবে না।
// শব্দ না লিখলে: StatelessWidget করলে mode বা otpSent বদলালে স্ক্রিন আপডেট হতো না!
class LoginPage extends StatefulWidget {
  // [লাইন ৮] কাজ: অ্যাপটি কোন রোলের ('student' না 'admin') তা ধরে রাখে।
  final String role;
  // [লাইন ৯] কাজ: কনস্ট্রাক্টর; role দেওয়া বাধ্যতামূলক (required)।
  const LoginPage({super.key, required this.role});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

// [লাইন ১৪] কাজ: ফর্ম কন্ট্রোলার, বর্তমান মোড, হলের তালিকা এবং বাটনের লজিক ধরে রাখে।
class _LoginPageState extends State<LoginPage> {
  // [লাইন ১৫–১৮] কাজ: Email, Password, Name এবং OTP ইনপুট বক্সের টেক্সট পড়ার ও পরিষ্কার করার কন্ট্রোলার।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: TextEditingController(text: '...') দিলে অ্যাপ খুললেই বক্সে লেখা আগে থেকে বসানো থাকবে।
  final email = TextEditingController();
  final pw = TextEditingController();
  final name = TextEditingController();
  final otp = TextEditingController();

  // [লাইন ১৯] কাজ: স্ক্রিন এখন কোন মোডে আছে ('login', 'register', না 'forgot') তা ট্র্যাক করে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: 'register' দিলে অ্যাপ খোলার সাথে সাথেই সরাসরি রেজিস্ট্রেশন স্ক্রিন দেখাবে!
  String mode = 'login'; // 'login' | 'register' | 'forgot'

  // [লাইন ২০] কাজ: otpSent (ওটিপি পাঠানো হয়েছে কি না) ও busy (লোডিং অবস্থায় বাটন লক) ট্র্যাক করে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: busy = true থাকলে বাটনগুলো ধূসর (disabled) হয়ে যায়।
  bool otpSent = false, busy = false;

  // [লাইন ২১–২৩] কাজ: ৬টি হলের তালিকা, নির্বাচিত hallId এবং অ্যাডমিন ক্যাটাগরি (adminType) ধরে রাখে।
  List halls = [];
  int? hallId;
  String? adminType;

  // [লাইন ২৫] কাজ: বর্তমান অ্যাপটি অ্যাডমিনের কি না তা যাচাই করে।
  bool get isAdmin => widget.role == 'admin';

  // [লাইন ২৭] কাজ: সার্ভার থেকে ৬টি হলের তালিকা এনে ড্রপডাউনে লোড করে।
  Future<void> loadHalls() async {
    try {
      final h = await Api.halls();
      if (mounted) setState(() => halls = h);
    } catch (e) {
      if (mounted) toast(context, '$e');
    }
  }

  // [লাইন ৩৬] কাজ: Create Account বা Forgot Password-এর জন্য ইমেইলে ৬-অঙ্কের ওটিপি পাঠায়।
  Future<void> requestOtp() async {
    if (!email.text.contains('@')) return toast(context, 'Enter a valid email');
    if (mode == 'register') {
      if (name.text.trim().isEmpty) return toast(context, 'Enter your name');
      if (isAdmin && hallId == null) return toast(context, 'Select your hall');
      if (isAdmin && adminType == null) return toast(context, 'Select admin category');
    }
    setState(() => busy = true);
    try {
      final res = mode == 'forgot'
          ? await Api.forgotOtp(email.text.trim(), widget.role)
          : await Api.sendOtp(email.text.trim(), widget.role);
      if (!mounted) return;
      // [লাইন ৪৯] কাজ: otpSent = true করলে স্ক্রিনে ওটিপি ও পাসওয়ার্ড লেখার ধাপ চলে আসে।
      setState(() => otpSent = true);
      toast(context, res['emailed'] == true ? 'OTP sent to email' : 'OTP logged on server');
    } catch (e) {
      if (mounted) toast(context, '$e');
    }
    if (mounted) setState(() => busy = false);
  }

  // [লাইন ৫৭] কাজ: Login, Register অথবা Reset Password সাবমিট বাটনের মূল লজিক চালায়।
  Future<void> submit() async {
    setState(() => busy = true);
    try {
      if (mode == 'forgot') {
        await Api.resetPassword(email.text.trim(), otp.text.trim(), pw.text, widget.role);
        if (!mounted) return;
        toast(context, 'Password updated. Please login');
        setState(() {
          mode = 'login';
          otpSent = false;
          otp.clear();
          pw.clear();
        });
      } else {
        await Api.login(
          email.text.trim(), pw.text, widget.role,
          name: mode == 'register' ? name.text.trim() : null,
          otp: mode == 'register' ? otp.text.trim() : null,
          hallId: hallId, adminType: adminType,
        );
        if (!mounted) return;
        final page = isAdmin ? const AdminHome() : const StudentHome();
        // [লাইন ৭৮] কাজ: হোম পেজে নিয়ে যায় এবং লগ-ইন পেজ মুছে দেয় (Back চাপলে আর লগ-ইনে ফিরবে না)।
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => page), (_) => false);
      }
    } catch (e) {
      if (mounted) toast(context, '$e');
    }
    if (mounted) setState(() => busy = false);
  }

  // [লাইন ৮৫] কাজ: সব TextField-এর একই রকম বর্ডার ও লেবেল স্টাইল তৈরি করে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: OutlineInputBorder() বদলে UnderlineInputBorder() দিলে বক্সের বদলে নিচে দাগ দেখাবে।
  InputDecoration deco(String l) => InputDecoration(labelText: l, border: const OutlineInputBorder());

  // [লাইন ৮৭] কাজ: 'login', 'register' ও 'forgot' মোডের মধ্যে পরিবর্তন করে এবং রেজিস্টার হলে হলের তালিকা লোড করে।
  void switchMode(String m) {
    setState(() {
      mode = m;
      otpSent = false;
      otp.clear();
      pw.clear();
    });
    if (m == 'register' && isAdmin && halls.isEmpty) loadHalls();
  }

  @override
  // [লাইন ৯৭] কাজ: পুরো Login/Register/Forgot Password স্ক্রিনের UI আঁকে (কোনো AppBar বা Settings আইকন ছাড়া)।
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            // [লাইন ১০৩] কাজ: চারপাশে ২৪ পিক্সেল ফাঁকা জায়গা রাখে।
            padding: const EdgeInsets.all(24),
            child: Column(children: [
              // [লাইন ১০৫] কাজ: উপরে ৬৪ পিক্সেল টিল রঙের রেস্তোরাঁ আইকন দেখায়।
              const Icon(Icons.restaurant, size: 64, color: Colors.teal),
              const SizedBox(height: 8),
              Text(isAdmin ? '$appName Admin' : appName, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 24),

              if (mode == 'login') ...[
                TextField(controller: email, keyboardType: TextInputType.emailAddress, decoration: deco('Email')),
                const SizedBox(height: 12),
                // [লাইন ১১২] কাজ: obscureText: true মানে পাসওয়ার্ড ডট (••••) আকারে লুকানো থাকবে।
                TextField(controller: pw, obscureText: true, decoration: deco('Password')),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(onPressed: busy ? null : () => switchMode('forgot'), child: const Text('Forgot password?')),
                ),
                const SizedBox(height: 8),
                SizedBox(width: double.infinity, height: 48, child: FilledButton(onPressed: busy ? null : submit, child: const Text('Login'))),
                TextButton(onPressed: busy ? null : () => switchMode('register'), child: const Text('Create account')),
              ] else if (!otpSent) ...[
                if (mode == 'register') ...[
                  TextField(controller: name, decoration: deco('Name')),
                  const SizedBox(height: 12),
                ],
                TextField(controller: email, keyboardType: TextInputType.emailAddress, decoration: deco('Email')),
                if (mode == 'register' && isAdmin) ...[
                  const SizedBox(height: 12),
                  DropdownButtonFormField<int>(
                    initialValue: hallId,
                    isExpanded: true,
                    decoration: deco('Your hall (you will manage this hall)'),
                    items: [for (final h in halls) DropdownMenuItem<int>(value: h['id'], child: Text(h['name']))],
                    onChanged: (v) => setState(() => hallId = v),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: adminType,
                    isExpanded: true,
                    decoration: deco('Admin category'),
                    items: const [
                      DropdownMenuItem(value: 'serving', child: Text('Serving (payment & food serving)')),
                      DropdownMenuItem(value: 'administrative', child: Text('Administrative (menu, reports)')),
                    ],
                    onChanged: (v) => setState(() => adminType = v),
                  ),
                ],
                const SizedBox(height: 16),
                SizedBox(width: double.infinity, height: 48, child: FilledButton(onPressed: busy ? null : requestOtp, child: const Text('Send OTP'))),
                TextButton(onPressed: busy ? null : () => switchMode('login'), child: const Text('Back to Login')),
              ] else ...[
                Text(email.text.trim(), style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                TextField(controller: otp, keyboardType: TextInputType.number, decoration: deco('OTP')),
                const SizedBox(height: 12),
                TextField(
                  controller: pw,
                  obscureText: true,
                  decoration: deco(mode == 'forgot' ? 'New Password' : 'Password'),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: FilledButton(onPressed: busy ? null : submit, child: Text(mode == 'forgot' ? 'Reset Password' : 'Register')),
                ),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  TextButton(onPressed: busy ? null : requestOtp, child: const Text('Resend OTP')),
                  TextButton(onPressed: busy ? null : () => setState(() { otpSent = false; otp.clear(); }), child: const Text('Back')),
                ]),
              ],
            ]),
          ),
        ),
      ),
    );
  }
}
