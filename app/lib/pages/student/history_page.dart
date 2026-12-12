import 'package:flutter/material.dart';
import '../../api.dart';
import '../../common.dart';
import 'receipt_page.dart';

const _statusText = {
  'pending_payment': 'Awaiting cash',
  'paid': 'Reserved (Paid)',
  'served': 'Eaten ✅',
  'cancelled': 'Cancelled',
  'pickup_expired': '3h Expired (50% refund)',
  'expired': 'Expired — not paid',
};

/// Which hall, what, how much, when ordered, when paid.
class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});
  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> with Poller {
  List orders = [];

  @override
  void initState() {
    super.initState();
    startPolling(load, secs: 5);
  }

  Future<void> load() async {
    try {
      final o = await Api.call('GET', '/orders/mine');
      if (mounted) setState(() => orders = o);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    if (orders.isEmpty) return const Center(child: Text('No orders yet'));
    return ListView(padding: const EdgeInsets.all(12), children: [
      for (final o in orders)
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Expanded(child: Text(o['hall_name'] ?? '', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
                Text(_statusText[o['status']] ?? o['status'], style: const TextStyle(fontWeight: FontWeight.w600)),
              ]),
              const Divider(),
              for (final i in o['items']) Text('${i['qty']} × ${i['name']}   ${taka(i['price'] * i['qty'])}'),
              const SizedBox(height: 6),
              Text('Total ${taka(o['total'])}  •  ${o['method'] == 'bkash' ? 'bKash' : 'Cash'}', style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text('Ordered: ${fmtTime(o['created_at'])}'),
              if (o['paid_at'] != null) Text('Paid: ${fmtTime(o['paid_at'])}'),
              if (o['status'] == 'cancelled' || o['status'] == 'pickup_expired')
                Text('Refund: ${taka(o['refund_amount'] ?? 0)}  •  Deducted: ${taka(o['fee_amount'] ?? 0)}',
                    style: const TextStyle(color: Colors.deepOrange)),
              if (o['status'] == 'paid' || o['status'] == 'pending_payment')
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: FilledButton.tonal(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ReceiptPage(orderId: o['id']))),
                    child: Text(o['status'] == 'paid' ? 'Show Receipt' : 'Show Payment QR'),
                  ),
                ),
            ]),
          ),
        ),
    ]);
  }
}
