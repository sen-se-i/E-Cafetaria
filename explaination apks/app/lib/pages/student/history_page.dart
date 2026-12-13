// কাজ: Material UI উইজেটগুলো (Card, ListView, FilledButton, Divider) ইমপোর্ট করে।
// শব্দ: import = অন্য লাইব্রেরি আনা; package:flutter/material.dart = ফ্লাটারের বিল্ট-ইন UI প্যাকেজ।
// না লিখলে: হিস্ট্রি পেজের কোনো UI উইজেট চেনা যাবে না (কম্পাইল এরর)।
// শব্দ না লিখলে: 'package:' বা ';' বাদ দিলে সিনট্যাক্স এরর হবে।
// পরিবর্তন করলে স্ক্রিনে কী হবে: Material উইজেটগুলো কাজ করবে না।
import 'package:flutter/material.dart';

// কাজ: GET /orders/mine কল করে নিজের অর্ডার আনার জন্য api.dart ইমপোর্ট করে।
// শব্দ: '../../api.dart' = দুই ধাপ উপরের api.dart ফাইল।
// না লিখলে: Api.call() পাওয়া যাবে না।
// শব্দ না লিখলে: '../../' পাথ বাদ দিলে ফাইল খুঁজে পাবে না।
// পরিবর্তন করলে স্ক্রিনে কী হবে: অর্ডার হিস্ট্রি লোড করা যাবে না।
import '../../api.dart';

// কাজ: Poller মিক্সিন, taka() এবং fmtTime() ব্যবহারের জন্য common.dart ইমপোর্ট করে।
// শব্দ: '../../common.dart' = সাধারণ হেল্পার ফাইল।
// না লিখলে: পোলিং ও ফরম্যাটিং কাজ করবে না।
// শব্দ না লিখলে: কোটেশন বাদ দিলে সিনট্যাক্স এরর হবে।
// পরিবর্তন করলে স্ক্রিনে কী হবে: লাইভ আপডেট বন্ধ হয়ে যাবে।
import '../../common.dart';

// কাজ: সক্রিয় অর্ডার থেকে আবার ReceiptPage খোলার জন্য receipt_page.dart ইমপোর্ট করে।
// শব্দ: 'receipt_page.dart' = একই student ফোল্ডারের রসিদ পেজ ফাইল।
// না লিখলে: Show Receipt / Show Payment QR বাটন কাজ করবে না।
// শব্দ না লিখলে: '.dart' বাদ দিলে ফাইল খুঁজে পাবে না।
// পরিবর্তন করলে স্ক্রিনে কী হবে: হিস্ট্রি থেকে QR রসিদে যাওয়া যাবে না।
import 'receipt_page.dart';

// কাজ: ব্যাকএন্ডের স্ট্যাটাস কোডগুলোকে মানুষের পড়ার মতো সুন্দর টেক্সটে ম্যাপ করে।
// শব্দ: const _statusText = {...} = স্ট্যাটাস টেক্সট ম্যাপ (প্রাইভেট ও স্থির)।
// না লিখলে: স্ক্রিনে 'pending_payment' বা 'pickup_expired'-এর মতো কোড দেখা যেত।
// শব্দ না লিখলে: const বাদ দিলে কম্পাইল-টাইম কনস্ট্যান্ট থাকবে না।
// পরিবর্তন করলে স্ক্রিনে কী হবে: 'Eaten ✅' বদলে 'Collected' দিলে কার্ডে 'Collected' দেখাবে।
const _statusText = {
  'pending_payment': 'Awaiting cash',
  'paid': 'Reserved (Paid)',
  'served': 'Eaten ✅',
  'cancelled': 'Cancelled',
  'pickup_expired': '3h Expired (50% refund)',
  'expired': 'Expired — not paid',
};

// কাজ: শিক্ষার্থীর পুরোনো ও চলমান সব অর্ডারের তালিকা দেখানোর পেজ।
// শব্দ: class HistoryPage = ক্লাসের নাম; extends StatefulWidget = যার ভেতরে অর্ডারের তালিকা আপডেট হয়।
// না লিখলে: শিক্ষার্থী আগের অর্ডার বা রিফান্ডের হিসাব দেখতে পারবে না।
// শব্দ না লিখলে: StatefulWidget না হলে পোলিং করে অটো-রিফ্রেশ করা যেত না।
// পরিবর্তন করলে স্ক্রিনে কী হবে: History ট্যাব থাকবে না।
class HistoryPage extends StatefulWidget {
  // কাজ: HistoryPage-এর কনস্ট্যান্ট কনস্ট্রাক্টর।
  // শব্দ: const = অপরিবর্তনীয়; {super.key} = অপশনাল কী।
  // না লিখলে: const HistoryPage() হিসেবে তৈরি করা যাবে না।
  // শব্দ না লিখলে: const বাদ দিলে মেমোরি অপ্টিমাইজেশন কমবে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: দৃশ্যমান পরিবর্তন হয় না।
  const HistoryPage({super.key});

  // কাজ: প্যারেন্ট ক্লাসের createState() ওভাররাইড করে।
  @override
  // কাজ: HistoryPage-এর স্টেট অবজেক্ট (_HistoryPageState) তৈরি করে।
  // শব্দ: State<HistoryPage> = স্টেটের ধরন; createState() = স্টেট তৈরির মেথড।
  // না লিখলে: কম্পাইল এরর হবে।
  // শব্দ না লিখলে: => বাদ দিলে রিটার্ন এরর হবে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: পেজ কাজ করবে না।
  State<HistoryPage> createState() => _HistoryPageState();
}

// কাজ: Poller ব্যবহার করে প্রতি ৫ সেকেন্ড পরপর অর্ডার হিস্ট্রি রিফ্রেশ করে।
// শব্দ: class _HistoryPageState = প্রাইভেট স্টেট ক্লাস; with Poller = অটো-রিফ্রেশ মিক্সিন যুক্ত।
// না লিখলে: হিস্ট্রি অটো আপডেট হবে না।
// শব্দ না লিখলে: 'with Poller' বাদ দিলে startPolling() পাওয়া যাবে না।
// পরিবর্তন করলে স্ক্রিনে কী হবে: নতুন স্ট্যাটাস পেতে অ্যাপ রিস্টার্ট করতে হতো।
class _HistoryPageState extends State<HistoryPage> with Poller {
  // কাজ: সার্ভার থেকে আসা সব অর্ডারের তালিকা ধরে রাখে।
  // শব্দ: List = তালিকা টাইপ; orders = [] = শুরুতে খালি তালিকা।
  // না লিখলে: অর্ডার স্টোর করা যাবে না।
  // শব্দ না লিখলে: = [] না দিলে নাল এরর হবে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: সবসময় 'No orders yet' দেখাবে।
  List orders = [];

  // কাজ: প্যারেন্ট ক্লাসের initState() ওভাররাইড করে।
  @override
  // কাজ: ট্যাব চালু হলে প্রতি ৫ সেকেন্ড পরপর load() পোলিং শুরু করে।
  // শব্দ: void initState() = প্রারম্ভিক মেথড; startPolling(load, secs: 5) = প্রতি ৫ সেকেন্ডে কল।
  // না লিখলে: অর্ডার হিস্ট্রি লোডই হবে না।
  // শব্দ না লিখলে: super.initState() বাদ দিলে রানটাইম এরর দেবে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: secs: 2 দিলে ২ সেকেন্ড পরপর আরও দ্রুত আপডেট হবে।
  void initState() {
    super.initState();
    startPolling(load, secs: 5);
  }

  // কাজ: GET /orders/mine থেকে অর্ডার তালিকা এনে স্ক্রিন আপডেট করে।
  // শব্দ: Future<void> = অ্যাসিঙ্ক ফাংশন; load() = নাম; async = await ব্যবহারযোগ্য।
  // না লিখলে: সার্ভার থেকে ডেটা আসবে না।
  // শব্দ না লিখলে: async বাদ দিলে await Api.call কাজ করবে না।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: তালিকা খালি থাকবে।
  Future<void> load() async {
    try {
      // কাজ: সার্ভারে GET /orders/mine রিকোয়েস্ট পাঠায়।
      // শব্দ: final o = অর্ডার তালিকা; await Api.call(...) = অপেক্ষা করে ডেটা আনা।
      // না লিখলে: ডেটা আসবে না।
      // শব্দ না লিখলে: await বাদ দিলে Future অবজেক্ট রিটার্ন হতো।
      // পরিবর্তন করলে স্ক্রিনে কী হবে: অর্ডার দেখাবে না।
      final o = await Api.call('GET', '/orders/mine');
      // কাজ: পেজ স্ক্রিনে থাকলে orders আপডেট করে UI পুনরায় আঁকে।
      // শব্দ: if (mounted) = পেজ সক্রিয় আছে; setState(() => orders = o) = তালিকা সেট।
      // না লিখলে: ডেটা এলেও স্ক্রিনে দেখাবে না।
      // শব্দ না লিখলে: setState না দিলে 'No orders yet' থেকেই যেত।
      // পরিবর্তন করলে স্ক্রিনে কী হবে: স্ক্রিন আপডেট হবে না।
      if (mounted) setState(() => orders = o);
    } catch (_) {}
  }

  // কাজ: প্যারেন্ট ক্লাসের build() ওভাররাইড করে।
  @override
  // কাজ: অর্ডার না থাকলে 'No orders yet', নাহলে প্রতিটি অর্ডারের বিস্তারিত কার্ড দেখায়।
  // শব্দ: Widget build(BuildContext context) = স্ক্রিন তৈরির মেথড।
  // না লিখলে: পেজ রেন্ডার হবে না।
  // শব্দ না লিখলে: context বাদ দিলে Navigator.push কাজ করবে না।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: স্ক্রিন খালি থাকবে।
  Widget build(BuildContext context) {
    // কাজ: কোনো অর্ডার না থাকলে মাঝখানে 'No orders yet' দেখায়।
    // শব্দ: if (orders.isEmpty) = তালিকা খালি হলে; Center = মাঝখানে; Text('No orders yet') = বার্তা।
    // না লিখলে: অর্ডার না থাকলে সাদা ফাঁকা স্ক্রিন দেখা যেত।
    // শব্দ না লিখলে: return না দিলে নিচের ListView-ও চলত।
    // পরিবর্তন করলে স্ক্রিনে কী হবে: টেক্সট বদলালে খালি অবস্থার বার্তা বদলাবে।
    if (orders.isEmpty) return const Center(child: Text('No orders yet'));

    // কাজ: ১২ পিক্সেল প্যাডিংয়ে স্ক্রলযোগ্য অর্ডার কার্ডের তালিকা দেখায়।
    // শব্দ: return ListView = স্ক্রলযোগ্য তালিকা; padding: EdgeInsets.all(12) = চারদিকে ১২ পিক্সেল ফাঁকা।
    // না লিখলে: একাধিক অর্ডার স্ক্রল করা যাবে না।
    // শব্দ না লিখলে: padding বাদ দিলে কার্ডগুলো স্ক্রিনের কিনারায় লেগে থাকত।
    // পরিবর্তন করলে স্ক্রিনে কী হবে: নিচের অর্ডার কেটে যাবে।
    return ListView(padding: const EdgeInsets.all(12), children: [
      for (final o in orders)
        // কাজ: প্রতিটি অর্ডারের জন্য একটি কার্ড তৈরি করে।
        // শব্দ: Card = Material ডিজাইনের ছায়াযুক্ত বক্স।
        // না লিখলে: অর্ডারগুলোর মাঝে আলাদা বক্স ফ্রেম থাকবে না।
        // শব্দ না লিখলে: Card বাদ দিলে লেখাগুলো একসাথে মিশে যেত।
        // পরিবর্তন করলে স্ক্রিনে কী হবে: color প্রপার্টি দিলে কার্ডের রঙ বদলানো যাবে।
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            // কাজ: কার্ডের ভেতরের সব লেখা বাম দিক ঘেঁষে উপর-নিচ সাজায়।
            // শব্দ: Column = উল্লম্ব বিন্যাস; crossAxisAlignment: CrossAxisAlignment.start = বাম দিক ঘেঁষে।
            // না লিখলে: লেখা মাঝখানে চলে যেত।
            // শব্দ না লিখলে: CrossAxisAlignment.start না দিলে সব লেখা মাঝখানে (center) থাকত।
            // পরিবর্তন করলে স্ক্রিনে কী হবে: start বদলে center দিলে সব লেখা মাঝখানে আসবে।
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              // কাজ: বামে হলের নাম ও ডানে অর্ডারের স্ট্যাটাস দেখায়।
              // শব্দ: Row = পাশাপাশি; Expanded = বাকি জায়গা নেওয়া; _statusText[...] ?? o['status'] = বাংলা/ইংরেজি লেবেল।
              // না লিখলে: কোন হলের অর্ডার ও অবস্থা কী দেখাবে না।
              // শব্দ না লিখলে: Expanded না দিলে বড় হলের নাম ওভারফ্লো করত!
              // পরিবর্তন করলে স্ক্রিনে কী হবে: ফন্ট সাইজ বদলালে হেডার বড়-ছোট হবে।
              Row(children: [
                Expanded(child: Text(o['hall_name'] ?? '', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
                Text(_statusText[o['status']] ?? o['status'], style: const TextStyle(fontWeight: FontWeight.w600)),
              ]),

              // কাজ: হেডার ও আইটেমের মাঝে বিভাজক দাগ টানে।
              // শব্দ: const Divider() = পাতলা আনুভূমিক লাইন।
              // না লিখলে: দাগ থাকবে না।
              // শব্দ না লিখলে: const বাদ দিলেও চলবে।
              // পরিবর্তন করলে স্ক্রিনে কী হবে: কম গোছানো দেখাবে।
              const Divider(),

              // কাজ: অর্ডারের প্রতিটি খাবারের পরিমাণ, নাম ও দাম দেখায়।
              // শব্দ: for (final i in o['items']) = আইটেম লুপ; taka(...) = টাকার ফরম্যাট।
              // না লিখলে: কী খাবার অর্ডার হয়েছিল দেখাবে না।
              // শব্দ না লিখলে: i['price'] * i['qty'] না দিলে শুধু একটার দাম দেখাত।
              // পরিবর্তন করলে স্ক্রিনে কী হবে: ফরম্যাট বদলাবে।
              for (final i in o['items']) Text('${i['qty']} × ${i['name']}   ${taka(i['price'] * i['qty'])}'),

              // কাজ: আইটেম ও মোট বিলের মাঝে ৬ পিক্সেল ফাঁকা।
              // শব্দ: const SizedBox(height: 6) = ৬ পিক্সেল ফাঁকা।
              // না লিখলে: আইটেম ও মোট বিল লেগে থাকবে।
              // শব্দ না লিখলে: const বাদ দিলেও চলবে।
              // পরিবর্তন করলে স্ক্রিনে কী হবে: গ্যাপ বদলাবে।
              const SizedBox(height: 6),

              // কাজ: মোট বিল ও পেমেন্ট মাধ্যম (bKash বা Cash) মোটা অক্ষরে দেখায়।
              // শব্দ: Text('Total ... • ...') = মোট ও মাধ্যম; FontWeight.bold = মোটা ফন্ট।
              // না লিখলে: মোট কত খরচ হয়েছে ও কোন মাধ্যমে তা দেখাবে না।
              // শব্দ না লিখলে: style বাদ দিলে সাধারণ চিকন লেখায় দেখাত।
              // পরিবর্তন করলে স্ক্রিনে কী হবে: লেখা বাংলায় দেওয়া যাবে।
              Text('Total ${taka(o['total'])}  •  ${o['method'] == 'bkash' ? 'bKash' : 'Cash'}', style: const TextStyle(fontWeight: FontWeight.bold)),

              // কাজ: বিল ও সময়ের মাঝে ৪ পিক্সেল ফাঁকা।
              // শব্দ: const SizedBox(height: 4) = ৪ পিক্সেল ফাঁকা।
              // না লিখলে: সময় ও বিল লেগে থাকবে।
              // শব্দ না লিখলে: const বাদ দিলেও চলবে।
              // পরিবর্তন করলে স্ক্রিনে কী হবে: গ্যাপ বদলাবে।
              const SizedBox(height: 4),

              // কাজ: অর্ডার করার সময় দেখায়।
              // শব্দ: Text('Ordered: ${fmtTime(o['created_at'])}') = ফরম্যাটেড অর্ডারের সময়।
              // না লিখলে: কখন অর্ডার দেওয়া হয়েছিল দেখাবে না।
              // শব্দ না লিখলে: fmtTime() না দিলে ISO টাইমস্ট্যাম্প দেখাত।
              // পরিবর্তন করলে স্ক্রিনে কী হবে: 'Ordered:' বদলে 'অর্ডার:' করা যাবে।
              Text('Ordered: ${fmtTime(o['created_at'])}'),

              // কাজ: পেমেন্ট হয়ে থাকলে পেমেন্টের সময় দেখায়।
              // শব্দ: if (o['paid_at'] != null) = পেমেন্ট থাকলে; fmtTime(o['paid_at']) = পেমেন্টের সময়।
              // না লিখলে: কখন পেমেন্ট হয়েছে দেখাবে না।
              // শব্দ না লিখলে: != null চেক না করলে আনপেইড অর্ডারে 'Paid: ' ফাঁকা দেখাত।
              // পরিবর্তন করলে স্ক্রিনে কী হবে: শুধু পেইড অর্ডারেই এই লাইন আসবে।
              if (o['paid_at'] != null) Text('Paid: ${fmtTime(o['paid_at'])}'),

              // কাজ: অর্ডার বাতিল বা ৩ ঘণ্টা মেয়াদ শেষ হলে রিফান্ড ও কাটা ফি কমলা রঙে দেখায়।
              // শব্দ: if (o['status'] == 'cancelled' || o['status'] == 'pickup_expired') = বাতিল বা মেয়াদ শেষ; Colors.deepOrange = কমলা রঙ।
              // না লিখলে: কত টাকা ফেরত পাওয়া গেল হিস্ট্রিতে দেখাবে না।
              // শব্দ না লিখলে: '?? 0' না দিলে নাল হলে ক্র্যাশ করত।
              // পরিবর্তন করলে স্ক্রিনে কী হবে: Colors.deepOrange বদলে Colors.red দিলে লাল রঙে দেখাবে।
              if (o['status'] == 'cancelled' || o['status'] == 'pickup_expired')
                Text('Refund: ${taka(o['refund_amount'] ?? 0)}  •  Deducted: ${taka(o['fee_amount'] ?? 0)}',
                    style: const TextStyle(color: Colors.deepOrange)),

              // কাজ: অর্ডার এখনো সক্রিয় ('paid' বা 'pending_payment') থাকলে আবার QR রসিদ খোলার বাটন দেখায়।
              // শব্দ: if (o['status'] == 'paid' || o['status'] == 'pending_payment') = সক্রিয় অর্ডার; FilledButton.tonal = হালকা রঙিন বাটন।
              // না লিখলে: অ্যাপ বন্ধ করে আবার খুললে QR কোড ফিরে পাওয়ার উপায় থাকত না।
              // শব্দ না লিখলে: Navigator.push বাদ দিলে বাটনে চাপলে কিছুই হতো না।
              // পরিবর্তন করলে স্ক্রিনে কী হবে: বাটনের লেখা বদলালে টেক্সট বদলাবে।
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
