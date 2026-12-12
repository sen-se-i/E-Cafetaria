import 'package:flutter/material.dart';
import '../api.dart';
import '../common.dart';
import 'admin/admin_home.dart';
import 'student/student_home.dart';

class LoginPage extends StatefulWidget {
  final String role;
  const LoginPage({super.key, required this.role});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final email = TextEditingController();
  final pw = TextEditingController();
  final name = TextEditingController();
  final otp = TextEditingController();
  String mode = 'login'; // 'login' | 'register' | 'forgot'
  bool otpSent = false, busy = false;
  List halls = [];
  int? hallId;
  String? adminType;

  bool get isAdmin => widget.role == 'admin';

  Future<void> loadHalls() async {
    try {
      final h = await Api.halls();
      if (mounted) setState(() => halls = h);
    } catch (e) {
      if (mounted) toast(context, '$e');
    }
  }

  Future<void> requestOtp() async {
    if (!email.text.contains('@')) return toast(context, 'Enter a valid email');
    if (mode == 'register') {
      if (name.text.trim().isEmpty) return toast(context, 'Enter your name');
      if (hallId == null) return toast(context, 'Select your hall');
      if (isAdmin && adminType == null) return toast(context, 'Select admin category');
    }
    setState(() => busy = true);
    try {
      final res = mode == 'forgot'
          ? await Api.forgotOtp(email.text.trim(), widget.role)
          : await Api.sendOtp(email.text.trim(), widget.role);
      if (!mounted) return;
      setState(() => otpSent = true);
      toast(context, res['emailed'] == true ? 'OTP sent to email' : 'OTP logged on server');
    } catch (e) {
      if (mounted) toast(context, '$e');
    }
    if (mounted) setState(() => busy = false);
  }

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
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => page), (_) => false);
      }
    } catch (e) {
      if (mounted) toast(context, '$e');
    }
    if (mounted) setState(() => busy = false);
  }

  InputDecoration deco(String l) => InputDecoration(labelText: l, border: const OutlineInputBorder());

  void switchMode(String m) {
    setState(() {
      mode = m;
      otpSent = false;
      otp.clear();
      pw.clear();
    });
    if (m == 'register' && halls.isEmpty) loadHalls();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(children: [
              const Icon(Icons.restaurant, size: 64, color: Colors.teal),
              const SizedBox(height: 8),
              Text(isAdmin ? '$appName Admin' : appName, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 24),
              if (mode == 'login') ...[
                TextField(controller: email, keyboardType: TextInputType.emailAddress, decoration: deco('Email')),
                const SizedBox(height: 12),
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
                if (mode == 'register') ...[
                  const SizedBox(height: 12),
                  DropdownButtonFormField<int>(
                    initialValue: hallId,
                    isExpanded: true,
                    decoration: deco(isAdmin ? 'Your hall (you will manage this hall)' : 'Your hall'),
                    items: [for (final h in halls) DropdownMenuItem<int>(value: h['id'], child: Text(h['name']))],
                    onChanged: (v) => setState(() => hallId = v),
                  ),
                  if (isAdmin) ...[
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
