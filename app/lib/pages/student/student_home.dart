import 'package:flutter/material.dart';
import '../../common.dart';
import 'history_page.dart';
import 'menu_page.dart';

class StudentHome extends StatefulWidget {
  const StudentHome({super.key});
  @override
  State<StudentHome> createState() => _StudentHomeState();
}

class _StudentHomeState extends State<StudentHome> {
  int tab = 0;
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: bar(context, appName),
        body: tab == 0 ? MenuPage(onOrdered: () => setState(() => tab = 1)) : const HistoryPage(),
        bottomNavigationBar: NavigationBar(
          selectedIndex: tab,
          onDestinationSelected: (i) => setState(() => tab = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.restaurant_menu), label: 'Menu'),
            NavigationDestination(icon: Icon(Icons.receipt_long), label: 'History'),
          ],
        ),
      );
}
