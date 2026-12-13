// কাজ: Material UI উইজেটগুলো (ExpansionTile, Table, TableRow, RefreshIndicator, ListView) ইমপোর্ট করে।
// শব্দ: import = অন্য লাইব্রেরি আনা; package:flutter/material.dart = ফ্লাটারের বিল্ট-ইন UI প্যাকেজ।
// না লিখলে: অ্যাডমিন হিস্ট্রি পেজের কোনো UI উইজেট চিনতে পারবে না (কম্পাইল এরর)।
// শব্দ না লিখলে: 'package:' বা ';' বাদ দিলে সিনট্যাক্স এরর হবে।
// পরিবর্তন করলে স্ক্রিনে কী হবে: Material উইজেটগুলো কাজ করবে না।
import 'package:flutter/material.dart';

// কাজ: GET /admin/history?days=30 কল করার জন্য api.dart ইমপোর্ট করে।
// শব্দ: '../../api.dart' = দুই ধাপ উপরের api.dart ফাইল।
// না লিখলে: Api.call() পাওয়া যাবে না।
// শব্দ না লিখলে: '../../' পাথ বাদ দিলে ফাইল খুঁজে পাবে না।
// পরিবর্তন করলে স্ক্রিনে কী হবে: বিক্রির ইতিহাস আনা যাবে না।
import '../../api.dart';

// কাজ: টাকার ফরম্যাট taka() ও বার্তা দেখানোর toast() ইমপোর্ট করে।
// শব্দ: '../../common.dart' = সাধারণ হেল্পার ফাইল।
// না লিখলে: taka() ও toast() কল করলে এরর দেবে।
// শব্দ না লিখলে: কোটেশন বাদ দিলে সিনট্যাক্স এরর হবে।
// পরিবর্তন করলে স্ক্রিনে কী হবে: টাকার হিসাব ও এরর দেখানো যাবে না।
import '../../common.dart';

// কাজ: হলের তারিখভিত্তিক পূর্ণ রিপোর্ট দেখানোর পেজ—মোট আয়, নগদ/বিকাশ/ফি/রিফান্ড, Cooked/Sold/Wasted টেবিল ও স্টাফ অ্যাক্টিভিটি।
// শব্দ: class AdminHistoryPage = ক্লাসের নাম; extends StatefulWidget = যার ভেতরে রিপোর্ট ডেটা লোড হয়।
// না লিখলে: Administrative অ্যাডমিন আগের দিনের হিসাব দেখতে পারবে না।
// শব্দ না লিখলে: StatefulWidget না হলে সার্ভার থেকে ডেটা এনে স্ক্রিন আপডেট করা যেত না।
// পরিবর্তন করলে স্ক্রিনে কী হবে: History ট্যাব থাকবে না।
class AdminHistoryPage extends StatefulWidget {
  // কাজ: AdminHistoryPage-এর কনস্ট্যান্ট কনস্ট্রাক্টর।
  // শব্দ: const = অপরিবর্তনীয়; {super.key} = অপশনাল কী।
  // না লিখলে: const AdminHistoryPage() হিসেবে তৈরি করা যাবে না।
  // শব্দ না লিখলে: const বাদ দিলে মেমোরি অপ্টিমাইজেশন কমবে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: দৃশ্যমান পরিবর্তন হয় না।
  const AdminHistoryPage({super.key});

  // কাজ: প্যারেন্ট ক্লাসের createState() ওভাররাইড করে।
  @override
  // কাজ: AdminHistoryPage-এর স্টেট অবজেক্ট (_AdminHistoryPageState) তৈরি করে।
  // শব্দ: State<AdminHistoryPage> = স্টেটের ধরন; createState() = স্টেট তৈরির মেথড।
  // না লিখলে: কম্পাইল এরর হবে।
  // শব্দ না লিখলে: => বাদ দিলে রিটার্ন এরর হবে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: পেজ কাজ করবে না।
  State<AdminHistoryPage> createState() => _AdminHistoryPageState();
}

// কাজ: সার্ভার থেকে গত ৩০ দিনের বিক্রির ও অপচয়ের রিপোর্ট এনে দেখায়।
// শব্দ: class _AdminHistoryPageState = প্রাইভেট স্টেট ক্লাস; extends State<AdminHistoryPage> = AdminHistoryPage-এর স্টেট।
// না লিখলে: ডেটা লোড ও সংরক্ষণ করা যাবে না।
// শব্দ না লিখলে: extends State<AdminHistoryPage> বাদ দিলে setState ও context পাওয়া যাবে না।
// পরিবর্তন করলে স্ক্রিনে কী হবে: কাজ করবে না।
class _AdminHistoryPageState extends State<AdminHistoryPage> {
  // কাজ: দিনভিত্তিক রিপোর্টের তালিকা রাখে (শুরুতে null মানে এখনো লোড হচ্ছে)।
  // শব্দ: List? = তালিকা অথবা null; days = দিনের তালিকা।
  // না লিখলে: লোডিং আর খালি অবস্থার পার্থক্য করা যাবে না।
  // শব্দ না লিখলে: '?' বাদ দিলে শুরুতেই 'No history yet' দেখাত।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: ডেটা আসার আগে স্পিনার দেখায়।
  List? days;

  // কাজ: প্যারেন্ট ক্লাসের initState() ওভাররাইড করে।
  @override
  // কাজ: ট্যাব খোলার সাথে সাথে হিস্ট্রি লোড করে।
  // শব্দ: void initState() = প্রারম্ভিক মেথড; load() = রিপোর্ট আনার ফাংশন।
  // না লিখলে: রিপোর্ট লোড হবে না।
  // শব্দ না লিখলে: super.initState() বাদ দিলে রানটাইম এরর দেবে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: সারাক্ষণ লোডিং স্পিনার ঘুরবে।
  void initState() {
    super.initState();
    load();
  }

  // কাজ: GET /admin/history?days=30 কল করে গত ৩০ দিনের বিস্তারিত হিসাব আনে।
  // শব্দ: Future<void> = অ্যাসিঙ্ক ফাংশন; load() = নাম; async = await ব্যবহারযোগ্য।
  // না লিখলে: সার্ভার থেকে হিসাব আসবে না।
  // শব্দ না লিখলে: async বাদ দিলে await Api.call কাজ করবে না।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: days=7 দিলে শুধু গত ৭ দিনের হিস্ট্রি আনবে।
  Future<void> load() async {
    try {
      // কাজ: সার্ভারে GET /admin/history?days=30 রিকোয়েস্ট পাঠায়।
      // শব্দ: final r = রিপোর্ট তালিকা; await Api.call(...) = অপেক্ষা করে ডেটা আনা।
      // না লিখলে: ডেটা আসবে না।
      // শব্দ না লিখলে: await বাদ দিলে Future অবজেক্ট রিটার্ন হতো।
      // পরিবর্তন করলে স্ক্রিনে কী হবে: স্পিনার ঘুরতেই থাকবে।
      final r = await Api.call('GET', '/admin/history?days=30');
      // কাজ: পেজ স্ক্রিনে থাকলে days আপডেট করে UI পুনরায় আঁকে।
      // শব্দ: if (mounted) = পেজ সক্রিয় আছে; setState(() => days = r) = তালিকা সেট।
      // না লিখলে: ডেটা এলেও স্ক্রিনে দেখাবে না।
      // শব্দ না লিখলে: setState না দিলে লোডিং স্পিনার সরবে না।
      // পরিবর্তন করলে স্ক্রিনে কী হবে: স্ক্রিন আপডেট হবে না।
      if (mounted) setState(() => days = r);
    } catch (e) {
      // কাজ: লোড ব্যর্থ হলে টোস্ট দেখায়।
      // শব্দ: catch (e) = এরর ধরা; toast(context, '$e') = বার্তা দেখানো।
      // না লিখলে: এরর হলে বোঝা যাবে না।
      // শব্দ না লিখলে: mounted চেক না করলে ক্র্যাশ হতে পারে।
      // পরিবর্তন করলে স্ক্রিনে কী হবে: নীরব ব্যর্থতা।
      if (mounted) toast(context, '$e');
    }
  }

  // কাজ: প্যারেন্ট ক্লাসের build() ওভাররাইড করে।
  @override
  // কাজ: লোডিং হলে স্পিনার, ফাঁকা হলে 'No history yet', নাহলে পুল-টু-রিফ্রেশসহ প্রতিদিনের ExpansionTile তালিকা আঁকে।
  // শব্দ: Widget build(BuildContext context) = স্ক্রিন তৈরির মেথড।
  // না লিখলে: পেজ রেন্ডার হবে না।
  // শব্দ না লিখলে: context বাদ দিলে build এরর দেবে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: স্ক্রিন খালি থাকবে।
  Widget build(BuildContext context) {
    // কাজ: ডেটা না আসা পর্যন্ত মাঝখানে ঘোরানো লোডিং স্পিনার দেখায়।
    // শব্দ: if (days == null) = এখনো লোড হয়নি; Center = মাঝখানে; CircularProgressIndicator = লোডিং স্পিনার।
    // না লিখলে: নিচের days!.isEmpty কল করলে নাল ক্র্যাশ হতো!
    // শব্দ না লিখলে: return না দিলে নিচের কোডও চলত।
    // পরিবর্তন করলে স্ক্রিনে কী হবে: নিরাপদ লোডিং অবস্থা।
    if (days == null) return const Center(child: CircularProgressIndicator());

    // কাজ: কোনো দিনের রেকর্ড না থাকলে 'No history yet' দেখায়।
    // শব্দ: if (days!.isEmpty) = তালিকা খালি হলে; Text('No history yet') = খালি বার্তা।
    // না লিখলে: রেকর্ড না থাকলে সাদা ফাঁকা স্ক্রিন দেখা যেত।
    // শব্দ না লিখলে: '!' বাদ দিলে নাল-সেফটি এরর দেবে।
    // পরিবর্তন করলে স্ক্রিনে কী হবে: লেখা বদলালে খালি অবস্থার বার্তা বদলাবে।
    if (days!.isEmpty) return const Center(child: Text('No history yet'));

    // কাজ: নিচে টানলে রিপোর্ট রিফ্রেশ করার সুবিধাসহ তালিকা দেখায়।
    // শব্দ: return RefreshIndicator = পুল-টু-রিফ্রেশ উইজেট; onRefresh: load = টানলে load() চালানো।
    // না লিখলে: পুল-টু-রিফ্রেশ কাজ করবে না।
    // শব্দ না লিখলে: onRefresh বাদ দিলে এরর হবে।
    // পরিবর্তন করলে স্ক্রিনে কী হবে: নতুন আপডেট আনতে ট্যাব বদলাতে হতো।
    return RefreshIndicator(
      onRefresh: load,
      child: ListView(children: [
        for (final d in days!)
          // কাজ: প্রতিটি তারিখের সারি যা চাপলে ভেতরের বিস্তারিত হিসাব ও টেবিল খুলে যায়।
          // শব্দ: ExpansionTile = ক্লিক করলে প্রসারিত হওয়া টাইল উইজেট।
          // না লিখলে: সব দিনের বিশাল টেবিল একসাথে খুলে থাকত।
          // শব্দ না লিখলে: ExpansionTile না দিয়ে ListTile দিলে ভেতরের টেবিল লুকানো যেত না।
          // পরিবর্তন করলে স্ক্রিনে কী হবে: initiallyExpanded: true দিলে সব দিন শুরুতেই খোলা থাকবে।
          ExpansionTile(
            // কাজ: তারিখের পাশে ওই দিনের মোট আয় মোটা লেখায় দেখায়।
            // শব্দ: title = প্রধান লেখা; '${d['day']}   ${taka(d['total'])}' = তারিখ ও টাকা; FontWeight.bold = মোটা।
            // না লিখলে: তারিখ ও মোট বিক্রি দেখাবে না।
            // শব্দ না লিখলে: taka() না দিলে '৳' চিহ্ন থাকত না।
            // পরিবর্তন করলে স্ক্রিনে কী হবে: রঙ বা সাইজ বদলানো যাবে।
            title: Text('${d['day']}   ${taka(d['total'])}', style: const TextStyle(fontWeight: FontWeight.bold)),

            // কাজ: মোট অর্ডার, কয়টি সার্ভ হয়েছে এবং ডে-ক্লোজ হয়েছে কিনা তা সাবটাইটেলে দেখায়।
            // শব্দ: subtitle = নিচের ছোট লেখা; d['closed'] ? '' : ' • not closed' = বন্ধ না হলে সতর্কতা।
            // না লিখলে: সংক্ষিপ্ত সারাংশ দেখাবে না।
            // শব্দ না লিখলে: 'not closed' চেক না করলে কোন দিন ডে-ক্লোজ বাকি তা বোঝা যেত না।
            // পরিবর্তন করলে স্ক্রিনে কী হবে: 'not closed' বদলে 'বন্ধ হয়নি' করলে বাংলায় দেখাবে।
            subtitle: Text('${d['orders']} orders • ${d['served']} served${d['closed'] ? '' : ' • not closed'}'),

            // কাজ: খুলে যাওয়া অংশের চারপাশে প্যাডিং দেয়।
            // শব্দ: childrenPadding = ভেতরের অংশের ফাঁকা; EdgeInsets.fromLTRB(16, 0, 16, 12) = বাম-উপর-ডান-নিচ।
            // না লিখলে: ভেতরের লেখা স্ক্রিনের কিনারায় লেগে থাকত।
            // শব্দ না লিখলে: const বাদ দিলেও চলবে।
            // পরিবর্তন করলে স্ক্রিনে কী হবে: প্যাডিং কমবে-বাড়বে।
            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),

            // কাজ: খুলে যাওয়া অংশের লেখা বাম দিক ঘেঁষে সাজায়।
            // শব্দ: expandedCrossAxisAlignment = প্রসারিত অবস্থার অ্যালাইনমেন্ট; CrossAxisAlignment.start = বাম ঘেঁষে।
            // না লিখলে: লেখা মাঝখানে চলে যেত।
            // শব্দ না লিখলে: CrossAxisAlignment.start না দিলে ডিফল্ট মাঝখানে থাকত।
            // পরিবর্তন করলে স্ক্রিনে কী হবে: বাম দিকের বদলে মাঝখানে দেখাবে।
            expandedCrossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // কাজ: নগদ (Cash), বিকাশ (bKash) ও কাটা ফি (Fees)-এর মোট টাকা দেখায়।
              // শব্দ: Text('Cash ... • bKash ... • Fees ...') = মাধ্যমভিত্তিক আয়; taka(...) = টাকার ফরম্যাট।
              // না লিখলে: কোন মাধ্যমে কত টাকা এসেছে তা দেখাবে না।
              // শব্দ না লিখলে: '?? 0' না দিলে fees নাল হলে ক্র্যাশ করত।
              // পরিবর্তন করলে স্ক্রিনে কী হবে: লেখা বাংলায় দেওয়া যাবে।
              Text('Cash ${taka(d['cash'])}  •  bKash ${taka(d['bkash'])}  •  Fees ${taka(d['fees'] ?? 0)}'),

              // কাজ: মোট রিফান্ড, ক্যাশ মেয়াদোত্তীর্ণ, ৩ ঘণ্টা আনকালেক্টেড ও ক্যান্সেল অর্ডারের সংখ্যা দেখায়।
              // শব্দ: Text('Refunded ... • Cash Expired ... • 3h Uncollected ... • Cancelled ...') = বাতিল/মেয়াদ হিসাব।
              // না লিখলে: বাতিল ও মেয়াদোত্তীর্ণ অর্ডারের হিসাব দেখাবে না।
              // শব্দ না লিখলে: '?? 0' না দিলে পুরোনো রেকর্ডে ফিল্ড না থাকলে নাল আসত।
              // পরিবর্তন করলে স্ক্রিনে কী হবে: স্ট্যাটাসগুলোর নাম বদলানো যাবে।
              Text('Refunded ${taka(d['refunds'] ?? 0)}  •  Cash Expired ${d['expired']}  •  3h Uncollected ${d['pickup_expired'] ?? 0}  •  Cancelled ${d['cancelled'] ?? 0}'),

              // কাজ: সংখ্যা ও টেবিলের মাঝে ৮ পিক্সেল ফাঁকা।
              // শব্দ: const SizedBox(height: 8) = ৮ পিক্সেল ফাঁকা।
              // না লিখলে: লেখা ও টেবিল লেগে থাকবে।
              // শব্দ না লিখলে: const বাদ দিলেও চলবে।
              // পরিবর্তন করলে স্ক্রিনে কী হবে: গ্যাপ বদলাবে।
              const SizedBox(height: 8),

              // কাজ: Day Close করা না থাকলে কমলা সতর্কবার্তা দেখায়, করা থাকলে খাবারের টেবিল দেখায়।
              // শব্দ: if ((d['items'] as List).isEmpty) = ডে-ক্লোজ না হলে; Colors.deepOrange = কমলা রঙ।
              // না লিখলে: ডে-ক্লোজ না করলে ফাঁকা টেবিল দেখাত।
              // শব্দ না লিখলে: as List না দিলে isEmpty পাওয়া যেত না।
              // পরিবর্তন করলে স্ক্রিনে কী হবে: Colors.deepOrange বদলে Colors.red দিলে সতর্কবার্তা লাল হবে।
              if ((d['items'] as List).isEmpty)
                const Text('Day closing not entered (cooked / wasted unknown)', style: TextStyle(color: Colors.deepOrange))
              else
                // কাজ: খাবারের নাম (৩ গুণ জায়গা), Cooked, Sold ও Wasted কলামের টেবিল দেখায়।
                // শব্দ: Table = টেবিল লেআউট; columnWidths: {0: FlexColumnWidth(3)} = প্রথম কলাম ৩ গুণ চওড়া; TableRow = সারি।
                // না লিখলে: প্রতিটি খাবারের রান্না-বিক্রি-অপচয় সাজানো টেবিলে দেখাবে না।
                // শব্দ না লিখলে: FlexColumnWidth(3) না দিলে খাবারের নামের জায়গা ছোট হয়ে ভেঙে যেত।
                // পরিবর্তন করলে স্ক্রিনে কী হবে: হেডারগুলো বাংলায় লিখলে টেবিলের শিরোনাম বাংলা হবে।
                Table(columnWidths: const {0: FlexColumnWidth(3)}, children: [
                  const TableRow(children: [Text('Item', style: TextStyle(fontWeight: FontWeight.bold)), Text('Cooked', style: TextStyle(fontWeight: FontWeight.bold)), Text('Sold', style: TextStyle(fontWeight: FontWeight.bold)), Text('Wasted', style: TextStyle(fontWeight: FontWeight.bold))]),
                  for (final i in d['items']) TableRow(children: [Text('${i['name']}'), Text('${i['cooked']}'), Text('${i['sold']}'), Text('${i['wasted']}')]),
                ]),

              // কাজ: স্টাফ অ্যাক্টিভিটি থাকলে নিচে ৮ পিক্সেল ফাঁকা দিয়ে কোন স্টাফ কয়টি পেমেন্ট কনফার্ম ও কয়টি খাবার সার্ভ করেছে দেখায়।
              // শব্দ: if ((d['staff'] as List).isNotEmpty) ...[ = স্টাফ থাকলে; for (final s in d['staff']) = লুপ।
              // না লিখলে: কোন স্টাফ কতটি কাজ করেছে তার হিসাব দেখাবে না।
              // শব্দ না লিখলে: '...' (স্প্রেড) বাদ দিলে সিনট্যাক্স এরর হতো।
              // পরিবর্তন করলে স্ক্রিনে কী হবে: স্টাফদের কাজের হিসাব লুকানো থাকবে।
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
