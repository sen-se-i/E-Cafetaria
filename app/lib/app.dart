import 'dart:async';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'api.dart';

const appRole = String.fromEnvironment('APP_ROLE', defaultValue: 'student');

Future<void> appMain() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Api.loadServer();
  runApp(const ECafetariaApp());
}

class ECafetariaApp extends StatelessWidget {
  const ECafetariaApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: appRole == 'admin' ? 'E-Cafetaria Admin' : 'E-Cafetaria',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.deepOrange, useMaterial3: true),
        home: const LoginPage(role: appRole),
      );
}

void toast(BuildContext c, String m) =>
    ScaffoldMessenger.of(c).showSnackBar(SnackBar(content: Text(m)));

String taka(num v) => '৳${v.toStringAsFixed(v % 1 == 0 ? 0 : 2)}';

mixin Poller<T extends StatefulWidget> on State<T> {
  Timer? _t;
  void startPolling(VoidCallback f, {int secs = 3}) {
    f();
    _t = Timer.periodic(Duration(seconds: secs), (_) => f());
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }
}

// ───────────────────────── Login ─────────────────────────
class LoginPage extends StatefulWidget {
  final String role;
  const LoginPage({super.key, required this.role});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final email = TextEditingController();
  final pw = TextEditingController();
  final name = TextEditingController();
  final otp = TextEditingController();
  bool register = false, otpSent = false, busy = false;

  Future<void> editServer() async {
    final c = TextEditingController(text: Api.baseUrl);
    final ok = await showDialog<bool>(
      context: context,
      builder: (d) => AlertDialog(
        title: const Text('Server URL'),
        content: TextField(controller: c, decoration: const InputDecoration(border: OutlineInputBorder())),
        actions: [
          TextButton(onPressed: () => Navigator.pop(d, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(d, true), child: const Text('Save')),
        ],
      ),
    );
    if (ok == true) await Api.saveServer(c.text);
  }

  Future<void> requestOtp() async {
    if (name.text.trim().isEmpty || !email.text.contains('@')) {
      return toast(context, 'Enter name and valid email');
    }
    setState(() => busy = true);
    try {
      final res = await Api.sendOtp(email.text.trim(), widget.role);
      if (!mounted) return;
      setState(() => otpSent = true);
      toast(context, res['emailed'] == true ? 'OTP sent to email' : 'OTP logged on server');
    } catch (e) {
      if (mounted) toast(context, '$e');
    }
    if (mounted) setState(() => busy = false);
  }

  Future<void> submit() async {
    setState(() => busy = true);
    try {
      await Api.login(
        email.text.trim(),
        pw.text,
        widget.role,
        name: register ? name.text.trim() : null,
        otp: register ? otp.text.trim() : null,
      );
      if (!mounted) return;
      final page = widget.role == 'admin' ? const AdminHome() : const StudentHome();
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => page), (_) => false);
    } catch (e) {
      if (mounted) toast(context, '$e');
    }
    if (mounted) setState(() => busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final isAdmin = widget.role == 'admin';
    return Scaffold(
      appBar: AppBar(actions: [IconButton(icon: const Icon(Icons.settings), onPressed: editServer)]),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(children: [
            const Icon(Icons.restaurant, size: 64, color: Colors.deepOrange),
            const SizedBox(height: 8),
            Text(isAdmin ? 'E-Cafetaria Admin' : 'E-Cafetaria', style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            if (!register) ...[
              TextField(controller: email, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder())),
              const SizedBox(height: 12),
              TextField(controller: pw, obscureText: true, decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder())),
              const SizedBox(height: 16),
              SizedBox(width: double.infinity, height: 48, child: FilledButton(onPressed: busy ? null : submit, child: const Text('Login'))),
            ] else if (!otpSent) ...[
              TextField(controller: name, decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder())),
              const SizedBox(height: 12),
              TextField(controller: email, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder())),
              const SizedBox(height: 16),
              SizedBox(width: double.infinity, height: 48, child: FilledButton(onPressed: busy ? null : requestOtp, child: const Text('Send OTP'))),
            ] else ...[
              Text(email.text.trim(), style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 12),
              TextField(controller: otp, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'OTP', border: OutlineInputBorder())),
              const SizedBox(height: 12),
              TextField(controller: pw, obscureText: true, decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder())),
              const SizedBox(height: 16),
              SizedBox(width: double.infinity, height: 48, child: FilledButton(onPressed: busy ? null : submit, child: const Text('Register'))),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                TextButton(onPressed: busy ? null : requestOtp, child: const Text('Resend OTP')),
                TextButton(onPressed: busy ? null : () => setState(() { otpSent = false; otp.clear(); }), child: const Text('Back')),
              ]),
            ],
            TextButton(
              onPressed: busy ? null : () => setState(() { register = !register; otpSent = false; otp.clear(); }),
              child: Text(register ? 'Login' : 'Create account'),
            ),
          ]),
        ),
      ),
    );
  }
}

AppBar bar(BuildContext c, String title) => AppBar(
      title: Text(title),
      actions: [
        IconButton(
          icon: const Icon(Icons.logout),
          onPressed: () {
            Api.logout();
            Navigator.pushAndRemoveUntil(c, MaterialPageRoute(builder: (_) => const LoginPage(role: appRole)), (_) => false);
          },
        ),
      ],
    );

// ───────────────────────── Student ─────────────────────────
class StudentHome extends StatefulWidget {
  const StudentHome({super.key});
  @override
  State<StudentHome> createState() => _StudentHomeState();
}

class _StudentHomeState extends State<StudentHome> {
  int tab = 0;
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: bar(context, 'E-Cafetaria'),
        body: tab == 0 ? MenuTab(onOrdered: () => setState(() => tab = 1)) : const MyOrdersTab(),
        bottomNavigationBar: NavigationBar(
          selectedIndex: tab,
          onDestinationSelected: (i) => setState(() => tab = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.restaurant_menu), label: 'Menu'),
            NavigationDestination(icon: Icon(Icons.receipt_long), label: 'Orders'),
          ],
        ),
      );
}

class MenuTab extends StatefulWidget {
  final VoidCallback onOrdered;
  const MenuTab({super.key, required this.onOrdered});
  @override
  State<MenuTab> createState() => _MenuTabState();
}

class _MenuTabState extends State<MenuTab> {
  List menu = [];
  String? error;
  final cart = <int, int>{};

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    try {
      final m = await Api.call('GET', '/menu');
      if (mounted) setState(() { menu = m; error = null; });
    } catch (e) {
      if (mounted) setState(() => error = '$e');
    }
  }

  num get total => menu.fold<num>(0, (s, m) => s + (cart[m['id']] ?? 0) * m['price']);
  int get count => cart.values.fold(0, (a, b) => a + b);

  Future<void> checkout() async {
    final method = await showModalBottomSheet<String>(
      context: context,
      builder: (c) => SafeArea(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          ListTile(title: Text(taka(total), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
          ListTile(leading: const Icon(Icons.phone_android), title: const Text('Pay with bKash'), onTap: () {}),
          ListTile(leading: const Icon(Icons.account_balance_wallet), title: const Text('Pay with Nagad'), onTap: () {}),
          ListTile(leading: const Icon(Icons.payments), title: const Text('Pay Cash'), onTap: () => Navigator.pop(c, 'cash')),
        ]),
      ),
    );
    if (method == null) return;
    try {
      await Api.call('POST', '/orders', {
        'method': method,
        'items': [for (final e in cart.entries) if (e.value > 0) {'id': e.key, 'qty': e.value}],
      });
      cart.clear();
      widget.onOrdered();
    } catch (e) {
      if (mounted) toast(context, '$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (error != null) return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Text(error!), TextButton(onPressed: load, child: const Text('Retry'))]));
    final cats = menu.map((m) => m['category']).toSet().toList();
    return Column(children: [
      Expanded(
        child: RefreshIndicator(
          onRefresh: load,
          child: ListView(children: [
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
                    IconButton(icon: const Icon(Icons.add_circle, color: Colors.deepOrange), onPressed: m['available'] == 1 ? () => setState(() => cart[m['id']] = (cart[m['id']] ?? 0) + 1) : null),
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
            child: SizedBox(width: double.infinity, child: FilledButton(onPressed: checkout, child: Text('Order • ${taka(total)}'))),
          ),
        ),
    ]);
  }
}

const statusLabel = {
  'awaiting_payment': 'Pay Cash',
  'placed': 'Placed',
  'preparing': 'Preparing',
  'ready': 'READY',
  'delivered': 'Delivered',
};

class MyOrdersTab extends StatefulWidget {
  const MyOrdersTab({super.key});
  @override
  State<MyOrdersTab> createState() => _MyOrdersTabState();
}

class _MyOrdersTabState extends State<MyOrdersTab> with Poller {
  List orders = [];
  String? prevReadyKey;

  @override
  void initState() {
    super.initState();
    startPolling(load);
  }

  Future<void> load() async {
    try {
      final o = await Api.call('GET', '/orders/mine');
      if (!mounted) return;
      final ready = (o as List).where((x) => x['status'] == 'ready').map((x) => x['id']).join(',');
      if (prevReadyKey != null && ready != prevReadyKey && ready.isNotEmpty) toast(context, 'Order READY');
      prevReadyKey = ready;
      setState(() => orders = o);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    if (orders.isEmpty) return const Center(child: Text('No orders'));
    return ListView(padding: const EdgeInsets.all(12), children: [
      for (final o in orders)
        Card(
          color: o['status'] == 'ready' ? Colors.green.shade100 : null,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Text('#${o['token_no']}', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const Spacer(),
                Text(statusLabel[o['status']] ?? o['status'], style: const TextStyle(fontWeight: FontWeight.w600)),
              ]),
              const Divider(),
              for (final i in o['items']) Text('${i['qty']} × ${i['name']}   ${taka(i['price'] * i['qty'])}'),
              const SizedBox(height: 4),
              Text('Total ${taka(o['total'])}', style: const TextStyle(fontWeight: FontWeight.bold)),
              if (!o['paid']) ...[
                const SizedBox(height: 12),
                Center(child: Text(o['code'], style: const TextStyle(fontSize: 32, letterSpacing: 6, fontWeight: FontWeight.bold))),
              ],
              if (o['qr'] != null) ...[
                const SizedBox(height: 12),
                Center(child: QrImageView(data: o['qr'], size: 180, backgroundColor: Colors.white)),
              ],
            ]),
          ),
        ),
    ]);
  }
}

// ───────────────────────── Admin ─────────────────────────
class AdminHome extends StatefulWidget {
  const AdminHome({super.key});
  @override
  State<AdminHome> createState() => _AdminHomeState();
}

class _AdminHomeState extends State<AdminHome> {
  int tab = 0;
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: bar(context, 'E-Cafetaria Admin'),
        body: switch (tab) {
          0 => const AdminOrdersTab(),
          1 => const AdminMenuTab(),
          _ => const AdminSalesTab(),
        },
        bottomNavigationBar: NavigationBar(
          selectedIndex: tab,
          onDestinationSelected: (i) => setState(() => tab = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.list_alt), label: 'Orders'),
            NavigationDestination(icon: Icon(Icons.restaurant_menu), label: 'Menu'),
            NavigationDestination(icon: Icon(Icons.bar_chart), label: 'Sales'),
          ],
        ),
      );
}

class AdminOrdersTab extends StatefulWidget {
  const AdminOrdersTab({super.key});
  @override
  State<AdminOrdersTab> createState() => _AdminOrdersTabState();
}

class _AdminOrdersTabState extends State<AdminOrdersTab> with Poller {
  List orders = [];

  @override
  void initState() {
    super.initState();
    startPolling(load, secs: 3);
  }

  Future<void> load() async {
    try {
      final q = await Api.call('GET', '/admin/orders');
      if (mounted) setState(() => orders = q);
    } catch (_) {}
  }

  Future<void> confirmCash(int id) async {
    try {
      await Api.call('POST', '/admin/pay/$id');
      load();
    } catch (e) {
      if (mounted) toast(context, '$e');
    }
  }

  Future<void> setStatus(int id, String s) async {
    try {
      await Api.call('POST', '/admin/status/$id', {'status': s});
      load();
    } catch (e) {
      if (mounted) toast(context, '$e');
    }
  }

  Future<void> scan() async {
    final qr = await Navigator.push<String>(context, MaterialPageRoute(builder: (_) => const ScanPage()));
    if (qr == null || !mounted) return;
    String title, body;
    bool good;
    try {
      final o = await Api.call('POST', '/redeem', {'qr': qr});
      title = 'Token #${o['token_no']}';
      body = (o['items'] as List).map((i) => '${i['qty']} × ${i['name']}').join('\n');
      good = true;
    } catch (e) {
      title = 'Rejected';
      body = '$e';
      good = false;
    }
    if (!mounted) return;
    load();
    showDialog(
      context: context,
      builder: (d) => AlertDialog(
        icon: Icon(good ? Icons.check_circle : Icons.cancel, color: good ? Colors.green : Colors.red, size: 52),
        title: Text(title),
        content: Text(body),
        actions: [TextButton(onPressed: () => Navigator.pop(d), child: const Text('OK'))],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        floatingActionButton: FloatingActionButton.extended(onPressed: scan, icon: const Icon(Icons.qr_code_scanner), label: const Text('Scan QR')),
        body: orders.isEmpty
            ? const Center(child: Text('No active orders'))
            : ListView(padding: const EdgeInsets.fromLTRB(12, 12, 12, 90), children: [
                for (final o in orders)
                  Card(
                    color: o['status'] == 'ready' ? Colors.green.shade100 : null,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Row(children: [
                          Text('#${o['token_no']}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          const Spacer(),
                          Text(o['paid'] ? o['status'].toString().toUpperCase() : 'CASH ${o['code']}'),
                        ]),
                        const SizedBox(height: 6),
                        for (final i in o['items']) Text('${i['qty']} × ${i['name']}'),
                        const SizedBox(height: 8),
                        Row(children: [
                          if (!o['paid'])
                            FilledButton(onPressed: () => confirmCash(o['id']), child: Text('Confirm ${taka(o['total'])}')),
                          if (o['paid'] && o['status'] == 'placed') ...[
                            FilledButton.tonal(onPressed: () => setStatus(o['id'], 'preparing'), child: const Text('Preparing')),
                            const SizedBox(width: 8),
                          ],
                          if (o['paid'] && o['status'] != 'ready')
                            FilledButton(onPressed: () => setStatus(o['id'], 'ready'), child: const Text('Ready')),
                        ]),
                      ]),
                    ),
                  ),
              ]),
      );
}

class ScanPage extends StatefulWidget {
  const ScanPage({super.key});
  @override
  State<ScanPage> createState() => _ScanPageState();
}

class _ScanPageState extends State<ScanPage> {
  bool done = false;
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Scan QR')),
        body: MobileScanner(
          onDetect: (cap) {
            final v = cap.barcodes.firstOrNull?.rawValue;
            if (v != null && !done) {
              done = true;
              Navigator.pop(context, v);
            }
          },
        ),
      );
}

class AdminMenuTab extends StatefulWidget {
  const AdminMenuTab({super.key});
  @override
  State<AdminMenuTab> createState() => _AdminMenuTabState();
}

class _AdminMenuTabState extends State<AdminMenuTab> {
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
    await (item == null ? Api.call('POST', '/menu', body) : Api.call('PUT', '/menu/${item['id']}', body));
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

class AdminSalesTab extends StatefulWidget {
  const AdminSalesTab({super.key});
  @override
  State<AdminSalesTab> createState() => _AdminSalesTabState();
}

class _AdminSalesTabState extends State<AdminSalesTab> {
  Map? report;
  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    try {
      final r = await Api.call('GET', '/admin/report');
      if (mounted) setState(() => report = r);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) => Center(
        child: report == null
            ? const CircularProgressIndicator()
            : Column(mainAxisSize: MainAxisSize.min, children: [
                Text(taka(report!['total']), style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text('${report!['orders']} orders'),
                Text('Cash ${taka(report!['cash'])} • Online ${taka(report!['online'])}'),
              ]),
      );
}
