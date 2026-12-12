import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../../api.dart';
import '../../common.dart';

/// Continuous scanner: stays open after every scan so the line keeps moving.
/// Handles both cash-payment QRs and receipt QRs. A 6-digit code can be typed if a QR will not scan.
class ScanPage extends StatefulWidget {
  const ScanPage({super.key});
  @override
  State<ScanPage> createState() => _ScanPageState();
}

class _ScanPageState extends State<ScanPage> {
  bool busy = false;
  bool? good;
  String title = 'Point the camera at a QR code', body = '';
  String? lastQr;
  DateTime lastAt = DateTime(2000);

  Future<void> send(Map<String, dynamic> payload) async {
    busy = true;
    try {
      final r = await Api.call('POST', '/admin/scan', payload);
      final o = r['order'];
      final items = (o['items'] as List).map((i) => '${i['qty']} × ${i['name']}').join('\n');
      if (r['kind'] == 'payment') {
        title = '💰 Payment confirmed — Token #${o['token_no']}';
        body = '${taka(o['total'])} received\n$items';
      } else {
        title = '🍽 Serve — Token #${o['token_no']}';
        body = '${r['student'] ?? ''}\n$items';
      }
      good = true;
    } catch (e) {
      title = 'Rejected';
      body = '$e';
      good = false;
    }
    if (mounted) setState(() {});
    await Future.delayed(const Duration(milliseconds: 1800));
    busy = false;
  }

  Future<void> enterCode() async {
    final c = TextEditingController();
    final code = await showDialog<String>(
      context: context,
      builder: (d) => AlertDialog(
        title: const Text('Enter 6-digit receipt code'),
        content: TextField(controller: c, keyboardType: TextInputType.number, maxLength: 6, autofocus: true),
        actions: [
          TextButton(onPressed: () => Navigator.pop(d), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(d, c.text.trim()), child: const Text('Serve')),
        ],
      ),
    );
    if (code != null && code.isNotEmpty) send({'code': code});
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Scan QR'), actions: [
          TextButton.icon(onPressed: enterCode, icon: const Icon(Icons.keyboard), label: const Text('Code')),
        ]),
        body: Column(children: [
          Expanded(
            child: MobileScanner(
              onDetect: (cap) {
                final v = cap.barcodes.firstOrNull?.rawValue;
                if (v == null || busy) return;
                if (v == lastQr && DateTime.now().difference(lastAt).inSeconds < 4) return;
                lastQr = v;
                lastAt = DateTime.now();
                send({'qr': v});
              },
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: good == null ? Colors.grey.shade200 : (good! ? Colors.green.shade100 : Colors.red.shade100),
            child: SafeArea(
              top: false,
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                if (body.isNotEmpty) Text(body, style: const TextStyle(fontSize: 16)),
              ]),
            ),
          ),
        ]),
      );
}
