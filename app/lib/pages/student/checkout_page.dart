import 'package:flutter/material.dart';
import '../../api.dart';
import '../../common.dart';
import 'receipt_page.dart';

/// Choose bKash or Cash, then place the order.
/// bKash: pays instantly and reserves food for 6h. Cash: opens a payment QR (valid 10 min) for the cashier to scan.
class CheckoutPage extends StatefulWidget {
  final int hallId;
  final String hallName;
  final List lines;
  final num total;
  const CheckoutPage({super.key, required this.hallId, required this.hallName, required this.lines, required this.total});
  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  bool busy = false;

  Future<void> place(String method) async {
    setState(() => busy = true);
    try {
      final o = await Api.call('POST', '/orders', {
        'hall_id': widget.hallId,
        'method': method,
        'items': [for (final l in widget.lines) {'id': l['id'], 'qty': l['qty']}],
      });
      if (!mounted) return;
      await Navigator.push(context, MaterialPageRoute(builder: (_) => ReceiptPage(orderId: o['id'])));
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (mounted) {
        toast(context, '$e');
        setState(() => busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Checkout')),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Text(widget.hallName, style: Theme.of(context).textTheme.titleLarge),
          const Divider(),
          for (final l in widget.lines) Text('${l['qty']} × ${l['name']}   ${taka(l['price'] * l['qty'])}'),
          const Divider(),
          Text('Total ${taka(widget.total)}', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          SizedBox(
            height: 52,
            child: FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: const Color(0xFFE2136E)),
              onPressed: busy ? null : () => place('bkash'),
              icon: const Icon(Icons.phone_android),
              label: const Text('Pay with bKash'),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 52,
            child: OutlinedButton.icon(
              onPressed: busy ? null : () => place('cash'),
              icon: const Icon(Icons.payments),
              label: const Text('Pay Cash (get QR for cashier)'),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Cash QR must be paid within 10 minutes.\nPaid food stays reserved for 6 hours (free cancel within 15 min; 25% fee after 15 min; 50% refund if not collected in 6 hours).',
            style: TextStyle(color: Colors.black54),
          ),
        ]),
      );
}
