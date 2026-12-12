import 'package:flutter/material.dart';
import '../../api.dart';
import '../../common.dart';
import 'day_close_page.dart';
import 'history_page.dart';
import 'menu_manage_page.dart';
import 'orders_page.dart';

class AdminHome extends StatefulWidget {
  const AdminHome({super.key});
  @override
  State<AdminHome> createState() => _AdminHomeState();
}

class _AdminHomeState extends State<AdminHome> {
  int tab = 0;

  @override
  Widget build(BuildContext context) {
    final u = Api.user!;
    final administrative = Api.isAdministrative;
    // Serving staff: payment + serving only. Administrative: everything for their hall.
    final tabs = <(String, IconData, Widget)>[
      ('Orders', Icons.list_alt, const OrdersPage()),
      if (administrative) ('Menu', Icons.restaurant_menu, const MenuManagePage()),
      if (administrative) ('Day Close', Icons.fact_check, const DayClosePage()),
      if (administrative) ('History', Icons.bar_chart, const AdminHistoryPage()),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(u['hall_name'] ?? appName, style: const TextStyle(fontSize: 17)),
          Text(administrative ? 'Administrative' : 'Serving', style: const TextStyle(fontSize: 12)),
        ]),
        actions: bar(context, '').actions,
      ),
      body: tabs[tab].$3,
      bottomNavigationBar: tabs.length < 2
          ? null
          : NavigationBar(
              selectedIndex: tab,
              onDestinationSelected: (i) => setState(() => tab = i),
              destinations: [for (final t in tabs) NavigationDestination(icon: Icon(t.$2), label: t.$1)],
            ),
    );
  }
}
