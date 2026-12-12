import 'package:flutter/material.dart';
import '../../api.dart';
import '../../common.dart';

/// Date-wise history for this hall: orders, revenue, cooked / sold / wasted, staff activity.
class AdminHistoryPage extends StatefulWidget {
  const AdminHistoryPage({super.key});
  @override
  State<AdminHistoryPage> createState() => _AdminHistoryPageState();
}

class _AdminHistoryPageState extends State<AdminHistoryPage> {
  List? days;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    try {
      final r = await Api.call('GET', '/admin/history?days=30');
      if (mounted) setState(() => days = r);
    } catch (e) {
      if (mounted) toast(context, '$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (days == null) return const Center(child: CircularProgressIndicator());
    if (days!.isEmpty) return const Center(child: Text('No history yet'));
    return RefreshIndicator(
      onRefresh: load,
      child: ListView(children: [
        for (final d in days!)
          ExpansionTile(
            title: Text('${d['day']}   ${taka(d['total'])}', style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('${d['orders']} orders • ${d['served']} served${d['closed'] ? '' : ' • not closed'}'),
            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Cash ${taka(d['cash'])}  •  bKash ${taka(d['bkash'])}  •  Fees ${taka(d['fees'] ?? 0)}'),
              Text('Refunded ${taka(d['refunds'] ?? 0)}  •  Cash Expired ${d['expired']}  •  3h Uncollected ${d['pickup_expired'] ?? 0}  •  Cancelled ${d['cancelled'] ?? 0}'),
              const SizedBox(height: 8),
              if ((d['items'] as List).isEmpty)
                const Text('Day closing not entered (cooked / wasted unknown)', style: TextStyle(color: Colors.deepOrange))
              else
                Table(columnWidths: const {0: FlexColumnWidth(3)}, children: [
                  const TableRow(children: [Text('Item', style: TextStyle(fontWeight: FontWeight.bold)), Text('Cooked', style: TextStyle(fontWeight: FontWeight.bold)), Text('Sold', style: TextStyle(fontWeight: FontWeight.bold)), Text('Wasted', style: TextStyle(fontWeight: FontWeight.bold))]),
                  for (final i in d['items']) TableRow(children: [Text('${i['name']}'), Text('${i['cooked']}'), Text('${i['sold']}'), Text('${i['wasted']}')]),
                ]),
              if ((d['staff'] as List).isNotEmpty) ...[
                const SizedBox(height: 8),
                for (final s in d['staff']) Text('${s['name']}: confirmed ${s['confirmed']} payments, served ${s['served']}'),
              ],
            ],
          ),
      ]),
    );
  }
}
