import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../api.dart';
import '../../common.dart';

/// Shows an order's live state:
///  pending cash → payment QR + 10 min countdown
///  paid         → reserved receipt QR (3h pickup window) + cancel with refund policy
///  served / cancelled / expired → status message (record stays in History)
class ReceiptPage extends StatefulWidget {
  final int orderId;
  const ReceiptPage({super.key, required this.orderId});
  @override
  State<ReceiptPage> createState() => _ReceiptPageState();
}

class _ReceiptPageState extends State<ReceiptPage> with Poller {
  Map? o;
  bool cancelling = false;

  @override
  void initState() {
    super.initState();
    startPolling(load, secs: 2);
  }

  Future<void> load() async {
    try {
      final list = await Api.call('GET', '/orders/mine') as List;
      final f = list.where((x) => x['id'] == widget.orderId);
      if (mounted && f.isNotEmpty) setState(() => o = f.first);
    } catch (_) {}
  }

  String _leftFrom(int? ms) {
    if (ms == null) return '';
    final s = (ms - DateTime.now().millisecondsSinceEpoch) ~/ 1000;
    if (s <= 0) return '0:00';
    final h = s ~/ 3600, m = (s % 3600) ~/ 60, sec = s % 60;
    return h > 0 ? '${h}h ${m.toString().padLeft(2, '0')}m' : '$m:${sec.toString().padLeft(2, '0')}';
  }

  bool _withinFreeCancel(Map x) {
    if (x['paid_at'] == null) return true;
    final paidMs = DateTime.parse(x['paid_at']).millisecondsSinceEpoch;
    return DateTime.now().millisecondsSinceEpoch - paidMs <= 15 * 60 * 1000;
  }

  Future<void> cancelOrder(Map x) async {
    final isPaid = x['status'] == 'paid';
    final free = _withinFreeCancel(x);
    final total = (x['total'] as num).toDouble();
    final fee = !isPaid || free ? 0.0 : (total * 0.25);
    final refund = !isPaid ? 0.0 : (total - fee);
    final msg = !isPaid
        ? 'Cancel this unpaid cash order?'
        : free
            ? 'Within 15 minutes of payment — full refund ${taka(refund)} (no fee).'
            : 'After 15 minutes of payment — 25% fee (${taka(fee)}) deducted. Refund: ${taka(refund)}.';

    final ok = await showDialog<bool>(
      context: context,
      builder: (d) => AlertDialog(
        title: const Text('Cancel Order?'),
        content: Text(msg),
        actions: [
          TextButton(onPressed: () => Navigator.pop(d, false), child: const Text('Keep')),
          FilledButton(onPressed: () => Navigator.pop(d, true), child: const Text('Cancel Order')),
        ],
      ),
    );
    if (ok != true) return;
    setState(() => cancelling = true);
    try {
      final updated = await Api.call('POST', '/orders/${x['id']}/cancel');
      if (mounted) {
        setState(() => o = updated);
        toast(context, isPaid ? 'Cancelled. Refund: ${taka(updated['refund_amount'])}' : 'Order cancelled');
      }
    } catch (e) {
      if (mounted) toast(context, '$e');
    }
    if (mounted) setState(() => cancelling = false);
  }

  Widget qr(String data, {String? caption, Color? border}) => Column(children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: Colors.white, border: Border.all(color: border ?? Colors.black12, width: 3), borderRadius: BorderRadius.circular(12)),
          child: QrImageView(data: data, size: 260, backgroundColor: Colors.white),
        ),
        if (caption != null) Padding(padding: const EdgeInsets.only(top: 8), child: Text(caption, textAlign: TextAlign.center)),
      ]);

  @override
  Widget build(BuildContext context) {
    final x = o;
    return Scaffold(
      appBar: AppBar(title: const Text('Receipt')),
      body: x == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(padding: const EdgeInsets.all(16), children: [
              Center(child: Text(x['hall_name'] ?? '', style: Theme.of(context).textTheme.titleLarge)),
              Center(child: Text('Token #${x['token_no']}', style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold))),
              const SizedBox(height: 12),
              if (x['status'] == 'pending_payment') ...[
                Center(child: Text('Pay cash within ${_leftFrom(x['expires_at'])}', style: const TextStyle(fontSize: 20, color: Colors.deepOrange, fontWeight: FontWeight.w600))),
                const SizedBox(height: 12),
                if (x['pay_qr'] != null)
                  qr(x['pay_qr'], caption: 'Show this QR to the cashier and pay ${taka(x['total'])}.\nYour receipt appears after the cashier scans it.', border: Colors.deepOrange),
                const SizedBox(height: 12),
                Center(child: TextButton(onPressed: cancelling ? null : () => cancelOrder(x), child: const Text('Cancel Order'))),
              ] else if (x['status'] == 'paid') ...[
                Center(
                  child: Text(
                    'Reserved • Collect within ${_leftFrom(x['pickup_expires_at'])}',
                    style: const TextStyle(fontSize: 16, color: Colors.teal, fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(height: 8),
                if (x['receipt_qr'] != null)
                  qr(x['receipt_qr'], caption: 'Show this QR to the serving staff to get your food.\nIt works only once.', border: Colors.green),
                const SizedBox(height: 8),
                Center(child: Text('Backup code: ${x['code']}', style: const TextStyle(fontSize: 20, letterSpacing: 3, fontWeight: FontWeight.w600))),
                const SizedBox(height: 12),
                Center(
                  child: OutlinedButton(
                    onPressed: cancelling ? null : () => cancelOrder(x),
                    child: Text(_withinFreeCancel(x) ? 'Cancel Order (Free — 100% refund)' : 'Cancel Order (25% fee — 75% refund)'),
                  ),
                ),
              ] else if (x['status'] == 'served')
                const Center(child: Text('✅ Food served. This receipt is no longer valid.', style: TextStyle(fontSize: 16)))
              else if (x['status'] == 'cancelled')
                Center(child: Text('❌ Order cancelled. Refund: ${taka(x['refund_amount'] ?? 0)} (Fee: ${taka(x['fee_amount'] ?? 0)})', style: const TextStyle(fontSize: 16), textAlign: TextAlign.center))
              else if (x['status'] == 'pickup_expired')
                Center(child: Text('⏰ 3-hour pickup time expired.\n50% refunded (${taka(x['refund_amount'] ?? 0)}), 50% deducted.', style: const TextStyle(fontSize: 16), textAlign: TextAlign.center))
              else
                const Center(child: Text('❌ Cash payment time expired. Order cancelled.', style: TextStyle(fontSize: 16))),
              const Divider(height: 32),
              for (final i in x['items']) Text('${i['qty']} × ${i['name']}   ${taka(i['price'] * i['qty'])}'),
              const SizedBox(height: 6),
              Text('Total ${taka(x['total'])}  •  ${x['method'] == 'bkash' ? 'bKash' : 'Cash'}', style: const TextStyle(fontWeight: FontWeight.bold)),
              Text('Paid: ${fmtTime(x['paid_at'])}'),
            ]),
    );
  }
}
