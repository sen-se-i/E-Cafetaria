import 'package:flutter/material.dart';
import '../../api.dart';
import '../../common.dart';
import 'checkout_page.dart';

/// Hall filter chips + that hall's menu. Students can order from any hall.
class MenuPage extends StatefulWidget {
  final VoidCallback onOrdered;
  const MenuPage({super.key, required this.onOrdered});
  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  List halls = [], menu = [];
  int? hallId;
  String? error;
  final cart = <int, int>{};

  @override
  void initState() {
    super.initState();
    hallId = Api.user?['hall_id'];
    init();
  }

  Future<void> init() async {
    try {
      final h = await Api.halls();
      if (mounted) {
        setState(() {
          halls = h;
          if (hallId == null && h.isNotEmpty) hallId = h.first['id'];
        });
      }
      await load();
    } catch (e) {
      if (mounted) setState(() => error = '$e');
    }
  }

  Future<void> load() async {
    try {
      final m = await Api.call('GET', '/menu?hall=$hallId');
      if (mounted) setState(() { menu = m; error = null; });
    } catch (e) {
      if (mounted) setState(() => error = '$e');
    }
  }

  num get total => menu.fold<num>(0, (s, m) => s + (cart[m['id']] ?? 0) * m['price']);
  int get count => cart.values.fold(0, (a, b) => a + b);
  String get hallName => halls.firstWhere((h) => h['id'] == hallId, orElse: () => {'name': ''})['name'];

  Future<void> checkout() async {
    final lines = [
      for (final m in menu)
        if ((cart[m['id']] ?? 0) > 0) {'id': m['id'], 'name': m['name'], 'price': m['price'], 'qty': cart[m['id']]}
    ];
    final done = await Navigator.push<bool>(
        context, MaterialPageRoute(builder: (_) => CheckoutPage(hallId: hallId!, hallName: hallName, lines: lines, total: total)));
    if (done == true) {
      cart.clear();
      widget.onOrdered();
    }
  }

  void pickHall(int id) {
    if (id == hallId) return;
    setState(() { hallId = id; cart.clear(); menu = []; });
    load();
  }

  @override
  Widget build(BuildContext context) {
    final cats = menu.map((m) => m['category']).toSet().toList();
    return Column(children: [
      SizedBox(
        height: 56,
        child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), children: [
          for (final h in halls)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(shortHall(h['name'])),
                selected: h['id'] == hallId,
                onSelected: (_) => pickHall(h['id']),
              ),
            ),
        ]),
      ),
      if (error != null)
        Expanded(child: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Text(error!), TextButton(onPressed: init, child: const Text('Retry'))])))
      else
        Expanded(
          child: RefreshIndicator(
            onRefresh: load,
            child: ListView(children: [
              if (Api.user?['hall_id'] != null && hallId != Api.user?['hall_id'])
                Container(
                  color: Colors.amber.shade100,
                  padding: const EdgeInsets.all(8),
                  child: Text('Ordering from $hallName (not your own hall)'),
                ),
              for (final c in cats) ...[
                Padding(padding: const EdgeInsets.fromLTRB(16, 16, 16, 4), child: Text(c, style: Theme.of(context).textTheme.titleMedium)),
                for (final m in menu.where((m) => m['category'] == c))
                  ListTile(
                    title: Text(m['name']),
                    subtitle: Text(m['available'] == 1 ? taka(m['price']) : 'Sold out'),
                    enabled: m['available'] == 1,
                    trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                      if ((cart[m['id']] ?? 0) > 0) ...[
                        IconButton(icon: const Icon(Icons.remove_circle_outline), onPressed: () => setState(() => cart[m['id']] = cart[m['id']]! - 1)),
                        Text('${cart[m['id']]}'),
                      ],
                      IconButton(
                        icon: const Icon(Icons.add_circle, color: Colors.teal),
                        onPressed: m['available'] == 1 ? () => setState(() => cart[m['id']] = (cart[m['id']] ?? 0) + 1) : null,
                      ),
                    ]),
                  ),
              ],
            ]),
          ),
        ),
      if (count > 0)
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: SizedBox(width: double.infinity, child: FilledButton(onPressed: checkout, child: Text('Checkout • ${taka(total)}'))),
          ),
        ),
    ]);
  }
}
