// কাজ: Material UI উইজেটগুলো (Scaffold, FloatingActionButton, Card, ListView) ইমপোর্ট করে।
// শব্দ: import = অন্য লাইব্রেরি আনা; package:flutter/material.dart = ফ্লাটারের বিল্ট-ইন UI প্যাকেজ।
// না লিখলে: অর্ডার তালিকার কোনো UI উইজেট চিনতে পারবে না (কম্পাইল এরর)।
// শব্দ না লিখলে: 'package:' বা ';' বাদ দিলে সিনট্যাক্স এরর হবে।
// পরিবর্তন করলে স্ক্রিনে কী হবে: Material উইজেটগুলো কাজ করবে না।
import 'package:flutter/material.dart';

// কাজ: GET /admin/orders থেকে আজকের অর্ডার আনার জন্য api.dart ইমপোর্ট করে।
// শব্দ: '../../api.dart' = দুই ধাপ উপরের api.dart ফাইল।
// না লিখলে: Api.call() পাওয়া যাবে না।
// শব্দ না লিখলে: '../../' পাথ বাদ দিলে ফাইল খুঁজে পাবে না।
// পরিবর্তন করলে স্ক্রিনে কী হবে: অর্ডার লোড হবে না।
import '../../api.dart';

// কাজ: Poller মিক্সিন ও taka() হেল্পারের জন্য common.dart ইমপোর্ট করে।
// শব্দ: '../../common.dart' = সাধারণ হেল্পার ফাইল।
// না লিখলে: অটো-রিফ্রেশ ও টাকার ফরম্যাট কাজ করবে না।
// শব্দ না লিখলে: কোটেশন বাদ দিলে সিনট্যাক্স এরর হবে।
// পরিবর্তন করলে স্ক্রিনে কী হবে: লাইভ অর্ডার দেখাবে না।
import '../../common.dart';

// কাজ: ভাসমান 'Scan QR' বাটনে চাপলে ScanPage খোলার জন্য scan_page.dart ইমপোর্ট করে।
// শব্দ: 'scan_page.dart' = একই admin ফোল্ডারের স্ক্যানার পেজ।
// না লিখলে: ScanPage ক্লাস চেনা যাবে না।
// শব্দ না লিখলে: '.dart' বাদ দিলে ফাইল খুঁজে পাবে না।
// পরিবর্তন করলে স্ক্রিনে কী হবে: QR স্ক্যানার খোলা যাবে না।
import 'scan_page.dart';

// কাজ: নিজ হলের আজকের সব অর্ডার দেখা (শুধু মনিটরিং) এবং 'Scan QR' বাটন দেখানোর পেজ।
// শব্দ: class OrdersPage = ক্লাসের নাম; extends StatefulWidget = যার ভেতরে অর্ডারের তালিকা আপডেট হয়।
// না লিখলে: অ্যাডমিন আজকের অর্ডার ও স্ক্যান বাটন পাবে না।
// শব্দ না লিখলে: StatefulWidget না হলে পোলিং করে নতুন অর্ডার অটো দেখানো যেত না।
// পরিবর্তন করলে স্ক্রিনে কী হবে: Orders ট্যাব থাকবে না।
class OrdersPage extends StatefulWidget {
  // কাজ: OrdersPage-এর কনস্ট্যান্ট কনস্ট্রাক্টর।
  // শব্দ: const = অপরিবর্তনীয়; {super.key} = অপশনাল কী।
  // না লিখলে: const OrdersPage() হিসেবে তৈরি করা যাবে না।
  // শব্দ না লিখলে: const বাদ দিলে মেমোরি অপ্টিমাইজেশন কমবে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: দৃশ্যমান পরিবর্তন হয় না।
  const OrdersPage({super.key});

  // কাজ: প্যারেন্ট ক্লাসের createState() ওভাররাইড করে।
  @override
  // কাজ: OrdersPage-এর স্টেট অবজেক্ট (_OrdersPageState) তৈরি করে।
  // শব্দ: State<OrdersPage> = স্টেটের ধরন; createState() = স্টেট তৈরির মেথড।
  // না লিখলে: কম্পাইল এরর হবে।
  // শব্দ না লিখলে: => বাদ দিলে রিটার্ন এরর হবে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: পেজ কাজ করবে না।
  State<OrdersPage> createState() => _OrdersPageState();
}

// কাজ: Poller দিয়ে প্রতি ৪ সেকেন্ড পরপর আজকের অর্ডার তালিকা সার্ভার থেকে রিফ্রেশ করে।
// শব্দ: class _OrdersPageState = প্রাইভেট স্টেট ক্লাস; with Poller = অটো-রিফ্রেশ মিক্সিন যুক্ত।
// না লিখলে: নতুন অর্ডার বা স্ক্যান করা স্ট্যাটাস অটো আপডেট হবে না।
// শব্দ না লিখলে: 'with Poller' বাদ দিলে startPolling() পাওয়া যাবে না।
// পরিবর্তন করলে স্ক্রিনে কী হবে: ম্যানুয়ালি পেজ বদলে ফিরতে হতো।
class _OrdersPageState extends State<OrdersPage> with Poller {
  // কাজ: আজকের অর্ডারগুলোর তালিকা ধরে রাখে।
  // শব্দ: List = তালিকা টাইপ; orders = [] = শুরুতে খালি তালিকা।
  // না লিখলে: অর্ডার স্টোর করার তালিকা থাকবে না।
  // শব্দ না লিখলে: = [] না দিলে নাল এরর হবে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: স্ক্রিন খালি থাকবে।
  List orders = [];

  // কাজ: প্যারেন্ট ক্লাসের initState() ওভাররাইড করে।
  @override
  // কাজ: ট্যাব চালু হওয়ার সাথে সাথে প্রতি ৪ সেকেন্ডে load() পোলিং শুরু করে।
  // শব্দ: void initState() = প্রারম্ভিক মেথড; startPolling(load, secs: 4) = প্রতি ৪ সেকেন্ডে কল।
  // না লিখলে: অর্ডার লোডই হবে না।
  // শব্দ না লিখলে: super.initState() বাদ দিলে রানটাইম এরর দেবে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: secs: 2 দিলে ২ সেকেন্ড পরপর আরও দ্রুত আপডেট হবে।
  void initState() {
    super.initState();
    startPolling(load, secs: 4);
  }

  // কাজ: GET /admin/orders কল করে নিজ হলের আজকের অর্ডারগুলো আনে।
  // শব্দ: Future<void> = অ্যাসিঙ্ক ফাংশন; load() = নাম; async = await ব্যবহারযোগ্য।
  // না লিখলে: অর্ডার ডেটা আসবে না।
  // শব্দ না লিখলে: async বাদ দিলে await Api.call কাজ করবে না।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: 'No orders today' দেখাবে।
  Future<void> load() async {
    try {
      // কাজ: সার্ভারে GET /admin/orders রিকোয়েস্ট পাঠায়।
      // শব্দ: final q = অর্ডার তালিকা; await Api.call(...) = অপেক্ষা করে ডেটা আনা।
      // না লিখলে: ডেটা আসবে না।
      // শব্দ না লিখলে: await বাদ দিলে Future অবজেক্ট রিটার্ন হতো।
      // পরিবর্তন করলে স্ক্রিনে কী হবে: অর্ডার দেখাবে না।
      final q = await Api.call('GET', '/admin/orders');
      // কাজ: পেজ স্ক্রিনে থাকলে orders আপডেট করে UI পুনরায় আঁকে।
      // শব্দ: if (mounted) = পেজ সক্রিয় আছে; setState(() => orders = q) = তালিকা সেট।
      // না লিখলে: ডেটা এলেও স্ক্রিনে দেখাবে না।
      // শব্দ না লিখলে: setState না দিলে স্ক্রিন আপডেট হবে না।
      // পরিবর্তন করলে স্ক্রিনে কী হবে: পুরোনো তালিকা থেকেই যেত।
      if (mounted) setState(() => orders = q);
    } catch (_) {}
  }

  // কাজ: সার্ভারের স্ট্যাটাস কোডকে অ্যাডমিনের জন্য স্পষ্ট বড় হাতের লেবেলে ম্যাপ করে।
  // শব্দ: static const _label = {...} = স্ট্যাটাস টেক্সট ম্যাপ।
  // না লিখলে: স্ক্রিনে 'pending_payment'-এর মতো কাঁচা কোড দেখাত।
  // শব্দ না লিখলে: static বাদ দিলে প্রতিটি ইনস্ট্যান্সে নতুন ম্যাপ তৈরি হতো।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: মানগুলো বাংলায় লিখলে কার্ডের ডানপাশে বাংলা স্ট্যাটাস দেখাবে।
  static const _label = {
    'pending_payment': 'WAITING FOR CASH',
    'paid': 'RESERVED — NOT SERVED',
    'served': 'SERVED',
    'cancelled': 'CANCELLED',
    'pickup_expired': '3H EXPIRED',
  };

  // কাজ: প্যারেন্ট ক্লাসের build() ওভাররাইড করে।
  @override
  // কাজ: নিচে ডানদিকে ভাসমান 'Scan QR' বাটন ও মাঝখানে রঙ-কোড করা অর্ডার কার্ড দেখায়।
  // শব্দ: Widget build(BuildContext context) = স্ক্রিন তৈরির মেথড; Scaffold = মূল কাঠামো।
  // না লিখলে: পেজ রেন্ডার হবে না।
  // শব্দ না লিখলে: context বাদ দিলে Navigator.push কাজ করবে না।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: স্ক্রিন খালি থাকবে।
  Widget build(BuildContext context) => Scaffold(
        // কাজ: নিচে ডানদিকে ভাসমান 'Scan QR' বাটন রাখে, যা চাপলে ScanPage খোলে এবং ফিরে এলে তালিকা রিফ্রেশ করে।
        // শব্দ: floatingActionButton = ভাসমান বাটন; FloatingActionButton.extended = আইকন ও লেখাসহ লম্বা বাটন; load() = ফেরার পর রিফ্রেশ।
        // না লিখলে: অ্যাডমিন QR স্ক্যানার খুলতে পারবে না।
        // শব্দ না লিখলে: load() বাদ দিলে স্ক্যান করে ফেরার পর ৪ সেকেন্ড অপেক্ষা করতে হতো।
        // পরিবর্তন করলে স্ক্রিনে কী হবে: label বদলালে বাটনের লেখা বদলাবে।
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () async {
            await Navigator.push(context, MaterialPageRoute(builder: (_) => const ScanPage()));
            load();
          },
          icon: const Icon(Icons.qr_code_scanner),
          label: const Text('Scan QR'),
        ),

        // কাজ: অর্ডার না থাকলে 'No orders today', নাহলে নিচে ৯০ পিক্সেল প্যাডিংসহ অর্ডারের তালিকা দেখায়।
        // শব্দ: body = মূল অংশ; orders.isEmpty ? ... : ListView(padding: EdgeInsets.fromLTRB(12, 12, 12, 90))।
        // না লিখলে: অর্ডার দেখাবে না।
        // শব্দ না লিখলে: bottom: 90 প্যাডিং না দিলে শেষ অর্ডারটি Scan QR বাটনের নিচে ঢাকা পড়ে যেত!
        // পরিবর্তন করলে স্ক্রিনে কী হবে: 'No orders today' বদলালে খালি অবস্থার লেখা বদলাবে।
        body: orders.isEmpty
            ? const Center(child: Text('No orders today'))
            : ListView(padding: const EdgeInsets.fromLTRB(12, 12, 12, 90), children: [
                for (final o in orders)
                  // কাজ: অর্ডারের অবস্থা অনুযায়ী কার্ডের রঙ ঠিক করে (served/cancelled/expired হলে ধূসর, paid হলে হালকা সবুজ)।
                  // শব্দ: Card = ছায়াযুক্ত বক্স; color = ব্যাকগ্রাউন্ড রঙ; Colors.grey.shade200 = ধূসর; Colors.green.shade50 = হালকা সবুজ।
                  // না লিখলে: কার্ডের আলাদা রঙ ও ফ্রেম থাকবে না।
                  // শব্দ না লিখলে: color প্রপার্টি বাদ দিলে সব কার্ড একই সাদা রঙের হতো, ফলে কোনটা বাকি বোঝা কঠিন হতো।
                  // পরিবর্তন করলে স্ক্রিনে কী হবে: Colors.green.shade50 বদলে Colors.teal.shade50 দিলে পেইড কার্ড টিল রঙের হবে।
                  Card(
                    color: (o['status'] == 'served' || o['status'] == 'cancelled' || o['status'] == 'pickup_expired')
                        ? Colors.grey.shade200
                        : (o['status'] == 'paid' ? Colors.green.shade50 : null),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      // কাজ: কার্ডের ভেতরের তথ্য বাম দিক ঘেঁষে উপর-নিচ সাজায়।
                      // শব্দ: Column = উল্লম্ব বিন্যাস; crossAxisAlignment: CrossAxisAlignment.start = বাম দিক ঘেঁষে।
                      // না লিখলে: লেখা মাঝখানে চলে যেত।
                      // শব্দ না লিখলে: CrossAxisAlignment.start না দিলে সব মাঝখানে থাকত।
                      // পরিবর্তন করলে স্ক্রিনে কী হবে: স্টাইল বদলালে অ্যালাইনমেন্ট বদলাবে।
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        // কাজ: বামে বড় টোকেন নম্বর (#) এবং ডানে সেমি-বোল্ড স্ট্যাটাস লেবেল দেখায়।
                        // শব্দ: Row = পাশাপাশি; Spacer() = মাঝের ফাঁকা জায়গা; _label[o['status']] ?? o['status'] = স্ট্যাটাস লেখা।
                        // না লিখলে: টোকেন ও স্ট্যাটাস দেখাবে না।
                        // শব্দ না লিখলে: Spacer() না দিলে লেখা দুটি গায়ে গায়ে লেগে থাকত।
                        // পরিবর্তন করলে স্ক্রিনে কী হবে: fontSize বাড়ালে টোকেন আরও বড় হবে।
                        Row(children: [
                          Text('#${o['token_no']}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          const Spacer(),
                          Text(_label[o['status']] ?? o['status'], style: const TextStyle(fontWeight: FontWeight.w600)),
                        ]),

                        // কাজ: হেডার ও আইটেমের মাঝে ৬ পিক্সেল ফাঁকা।
                        // শব্দ: const SizedBox(height: 6) = ৬ পিক্সেল ফাঁকা।
                        // না লিখলে: হেডার ও আইটেম লেগে থাকবে।
                        // শব্দ না লিখলে: const বাদ দিলেও চলবে।
                        // পরিবর্তন করলে স্ক্রিনে কী হবে: গ্যাপ বদলাবে।
                        const SizedBox(height: 6),

                        // কাজ: অর্ডারের প্রতিটি খাবারের পরিমাণ ও নাম দেখায়।
                        // শব্দ: for (final i in o['items']) = আইটেম লুপ; Text('${i['qty']} × ${i['name']}') = পরিমাণ ও নাম।
                        // না লিখলে: কী কী খাবার দিতে হবে তা দেখাবে না।
                        // শব্দ না লিখলে: '×' বাদ দিলে পরিমাণ ও নাম আলাদা বোঝা যেত না।
                        // পরিবর্তন করলে স্ক্রিনে কী হবে: ফরম্যাট বদলাবে।
                        for (final i in o['items']) Text('${i['qty']} × ${i['name']}'),

                        // কাজ: আইটেম ও মোট টাকার মাঝে ৪ পিক্সেল ফাঁকা।
                        // শব্দ: const SizedBox(height: 4) = ৪ পিক্সেল ফাঁকা।
                        // না লিখলে: আইটেম ও মোট টাকা লেগে থাকবে।
                        // শব্দ না লিখলে: const বাদ দিলেও চলবে।
                        // পরিবর্তন করলে স্ক্রিনে কী হবে: গ্যাপ বদলাবে।
                        const SizedBox(height: 4),

                        // কাজ: মোট টাকা ও পেমেন্ট মাধ্যম (bKash বা Cash) দেখায়।
                        // শব্দ: Text('${taka(o['total'])} • ...') = টাকা ও মাধ্যম।
                        // না লিখলে: কত টাকার অর্ডার এবং কোন মাধ্যমে তা দেখাবে না।
                        // শব্দ না লিখলে: taka() না দিলে '৳' চিহ্ন থাকত না।
                        // পরিবর্তন করলে স্ক্রিনে কী হবে: ফন্ট বোল্ড করলে আরও স্পষ্ট দেখাবে।
                        Text('${taka(o['total'])} • ${o['method'] == 'bkash' ? 'bKash' : 'Cash'}'),
                      ]),
                    ),
                  ),
              ]),
      );
}
