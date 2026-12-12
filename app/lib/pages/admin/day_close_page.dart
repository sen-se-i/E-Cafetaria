import 'package:flutter/material.dart';
import '../../api.dart';
import '../../common.dart';

/// End of day: enter how much of each item was cooked in total.
/// Sold comes from paid orders; Wasted (unsold) = cooked - sold.
class DayClosePage extends StatefulWidget {
  const DayClosePage({super.key});
  @override
  State<DayClosePage> createState() => _DayClosePageState();
}

class _DayClosePageState extends State<DayClosePage> {
  String day = '';
  List items = [];
  final ctrls = <int, TextEditingController>{};
  bool busy = false;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    try {
      final d = await Api.call('GET', '/admin/dayclose');
      for (final i in d['items']) {
        ctrls.putIfAbsent(i['id'], () => TextEditingController(text: i['cooked']?.toString() ?? ''));
      }
      if (mounted) setState(() { day = d['day']; items = d['items']; });
    } catch (e) {
      if (mounted) toast(context, '$e');
    }
  }

  Future<void> save() async {
    setState(() => busy = true);
    try {
      await Api.call('POST', '/admin/dayclose', {
        'items': [for (final i in items) {'id': i['id'], 'cooked': ctrls[i['id']]!.text.trim().isEmpty ? null : int.tryParse(ctrls[i['id']]!.text.trim())}],
      });
      if (mounted) toast(context, 'Day closing saved');
    } catch (e) {
      if (mounted) toast(context, '$e');
    }
    if (mounted) setState(() => busy = false);
  }

  @override
  Widget build(BuildContext context) => Column(children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Text('Day closing — $day\nEnter the total quantity cooked today. Wasted = cooked − sold.', textAlign: TextAlign.center),
        ),
        Expanded(
          child: ListView(children: [
            for (final i in items)
              ListTile(
                title: Text(i['name']),
                subtitle: Builder(builder: (_) {
                  final c = int.tryParse(ctrls[i['id']]!.text.trim());
                  return Text('Sold ${i['sold']}${c != null && c >= i['sold'] ? '  •  Wasted ${c - i['sold']}' : ''}');
                }),
                trailing: SizedBox(
                  width: 90,
                  child: TextField(
                    controller: ctrls[i['id']],
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Cooked', border: OutlineInputBorder(), isDense: true),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
              ),
          ]),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: SizedBox(width: double.infinity, child: FilledButton(onPressed: busy ? null : save, child: const Text('Save day closing'))),
          ),
        ),
      ]);
}
