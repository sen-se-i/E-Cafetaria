import 'package:flutter/material.dart';
import 'api.dart';
import 'common.dart';
import 'pages/login_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Api.loadServer();
  runApp(const DiningApp());
}

class DiningApp extends StatelessWidget {
  const DiningApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: appRole == 'admin' ? '$appName Admin' : appName,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
        home: const LoginPage(role: appRole),
      );
}
