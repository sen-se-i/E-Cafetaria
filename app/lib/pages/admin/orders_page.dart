import 'package:flutter/material.dart';
import '../../api.dart';
import '../../common.dart';
import 'scan_page.dart';

/// Today's orders for this hall (read-only) + Scan button (payment QR or receipt QR).
class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});
  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> with Poller {
  List orders = [];

  @override
  void initState() {
    super.initState();
    startPolling(load, secs: 4);
  }

  Future<void> load() async {
    try {
      final q = await Api.call('GET', '/admin/orders');
      if (mounted) setState(() => orders = q);
    } catch (_) {}
  }

  static const _label = {
    'pending_payment': 'WAITING FOR CASH',
    'paid': 'RESERVED — NOT SERVED',
    'served': 'SERVED',
    'cancelled': 'CANCELLED',
    'pickup_expired': '6H EXPIRED',
  };

  @override
  Widget build(BuildContext context) => Scaffold(
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () async {
            await Navigator.push(context, MaterialPageRoute(builder: (_) => const ScanPage()));
            load();
          },
          icon: const Icon(Icons.qr_code_scanner),
          label: const Text('Scan QR'),
        ),
        body: orders.isEmpty
            ? const Center(child: Text('No orders today'))
            : ListView(padding: const EdgeInsets.fromLTRB(12, 12, 12, 90), children: [
                for (final o in orders)
                  Card(
                    color: (o['status'] == 'served' || o['status'] == 'cancelled' || o['status'] == 'pickup_expired')
                        ? Colors.grey.shade200
                        : (o['status'] == 'paid' ? Colors.green.shade50 : null),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Row(children: [
                          Text('#${o['token_no']}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          const Spacer(),
                          Text(_label[o['status']] ?? o['status'], style: const TextStyle(fontWeight: FontWeight.w600)),
                        ]),
                        const SizedBox(height: 6),
                        for (final i in o['items']) Text('${i['qty']} × ${i['name']}'),
                        const SizedBox(height: 4),
                        Text('${taka(o['total'])} • ${o['method'] == 'bkash' ? 'bKash' : 'Cash'}'),
                      ]),
                    ),
                  ),
              ]),
      );
}
