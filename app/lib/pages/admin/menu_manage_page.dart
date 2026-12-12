import 'package:flutter/material.dart';
import '../../api.dart';
import '../../common.dart';

/// Administrative only: manage this hall's menu and sold-out toggle.
class MenuManagePage extends StatefulWidget {
  const MenuManagePage({super.key});
  @override
  State<MenuManagePage> createState() => _MenuManagePageState();
}

class _MenuManagePageState extends State<MenuManagePage> {
  List menu = [];
  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    try {
      final m = await Api.call('GET', '/menu');
      if (mounted) setState(() => menu = m);
    } catch (_) {}
  }

  Future<void> edit([Map? item]) async {
    final n = TextEditingController(text: item?['name']);
    final c = TextEditingController(text: item?['category'] ?? 'Meals');
    final p = TextEditingController(text: item?['price']?.toString());
    final ok = await showDialog<bool>(
      context: context,
      builder: (d) => AlertDialog(
        title: Text(item == null ? 'Add' : 'Edit'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: n, decoration: const InputDecoration(labelText: 'Name')),
          TextField(controller: c, decoration: const InputDecoration(labelText: 'Category')),
          TextField(controller: p, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Price')),
        ]),
        actions: [
          if (item != null) TextButton(onPressed: () async { await Api.call('DELETE', '/menu/${item['id']}'); if (d.mounted) Navigator.pop(d, false); }, child: const Text('Delete')),
          TextButton(onPressed: () => Navigator.pop(d, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(d, true), child: const Text('Save')),
        ],
      ),
    );
    if (ok != true || n.text.trim().isEmpty) return load();
    final body = {'name': n.text.trim(), 'category': c.text.trim(), 'price': double.tryParse(p.text) ?? 0, 'available': item?['available'] != 0};
    try {
      await (item == null ? Api.call('POST', '/menu', body) : Api.call('PUT', '/menu/${item['id']}', body));
    } catch (e) {
      if (mounted) toast(context, '$e');
    }
    load();
  }

  Future<void> toggle(Map m, bool v) async {
    await Api.call('PUT', '/menu/${m['id']}', {'name': m['name'], 'category': m['category'], 'price': m['price'], 'available': v});
    load();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        floatingActionButton: FloatingActionButton(onPressed: () => edit(), child: const Icon(Icons.add)),
        body: ListView(padding: const EdgeInsets.only(bottom: 80), children: [
          for (final m in menu)
            ListTile(
              title: Text(m['name']),
              subtitle: Text('${m['category']} • ${taka(m['price'])}'),
              onTap: () => edit(m),
              trailing: Switch(value: m['available'] == 1, onChanged: (v) => toggle(m, v)),
            ),
        ]),
      );
}
