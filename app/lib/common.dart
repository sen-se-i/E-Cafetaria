import 'dart:async';
import 'package:flutter/material.dart';
import 'api.dart';
import 'pages/login_page.dart';

const appRole = String.fromEnvironment('APP_ROLE', defaultValue: 'student');
const appName = 'SUST Hall Dining';

void toast(BuildContext c, String m) => ScaffoldMessenger.of(c).showSnackBar(SnackBar(content: Text(m)));

String taka(num v) => '৳${v.toStringAsFixed(v % 1 == 0 ? 0 : 2)}';

const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

/// "12 Dec, 5:08 PM" in the phone's local time
String fmtTime(String? iso) {
  if (iso == null) return '-';
  final d = DateTime.parse(iso).toLocal();
  final h = d.hour % 12 == 0 ? 12 : d.hour % 12;
  return '${d.day} ${_months[d.month - 1]}, $h:${d.minute.toString().padLeft(2, '0')} ${d.hour >= 12 ? 'PM' : 'AM'}';
}

mixin Poller<T extends StatefulWidget> on State<T> {
  Timer? _t;
  void startPolling(VoidCallback f, {int secs = 3}) {
    f();
    _t = Timer.periodic(Duration(seconds: secs), (_) => f());
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }
}

AppBar bar(BuildContext c, String title) => AppBar(
      title: Text(title),
      actions: [
        IconButton(
          icon: const Icon(Icons.logout),
          onPressed: () {
            Api.logout();
            Navigator.pushAndRemoveUntil(c, MaterialPageRoute(builder: (_) => const LoginPage(role: appRole)), (_) => false);
          },
        ),
      ],
    );

String shortHall(String name) => name.replaceAll(' Hall', '');
