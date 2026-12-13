// কাজ: Material UI উইজেটগুলো (Scaffold, Switch, AlertDialog, FloatingActionButton, ListTile) ইমপোর্ট করে।
// শব্দ: import = অন্য লাইব্রেরি আনা; package:flutter/material.dart = ফ্লাটারের বিল্ট-ইন UI প্যাকেজ।
// না লিখলে: মেনু ম্যানেজমেন্ট পেজের কোনো UI উইজেট চিনতে পারবে না (কম্পাইল এরর)।
// শব্দ না লিখলে: 'package:' বা ';' বাদ দিলে সিনট্যাক্স এরর হবে।
// পরিবর্তন করলে স্ক্রিনে কী হবে: Material উইজেটগুলো কাজ করবে না।
import 'package:flutter/material.dart';

// কাজ: GET/POST/PUT/DELETE /menu কল করার জন্য api.dart ইমপোর্ট করে।
// শব্দ: '../../api.dart' = দুই ধাপ উপরের api.dart ফাইল।
// না লিখলে: Api.call() পাওয়া যাবে না।
// শব্দ না লিখলে: '../../' পাথ বাদ দিলে ফাইল খুঁজে পাবে না।
// পরিবর্তন করলে স্ক্রিনে কী হবে: সার্ভারে মেনু যোগ বা পরিবর্তন করা যাবে না।
import '../../api.dart';

// কাজ: টাকার ফরম্যাট taka() ও বার্তা দেখানোর toast() ইমপোর্ট করে।
// শব্দ: '../../common.dart' = সাধারণ হেল্পার ফাইল।
// না লিখলে: taka() ও toast() কল করলে এরর দেবে।
// শব্দ না লিখলে: কোটেশন বাদ দিলে সিনট্যাক্স এরর হবে।
// পরিবর্তন করলে স্ক্রিনে কী হবে: দাম ও এরর মেসেজ দেখানো যাবে না।
import '../../common.dart';

// কাজ: শুধু Administrative অ্যাডমিনের জন্য—নিজের হলের মেনু আইটেম যোগ/এডিট/ডিলিট এবং 'Sold out' সুইচ নিয়ন্ত্রণ করার পেজ।
// শব্দ: class MenuManagePage = ক্লাসের নাম; extends StatefulWidget = যার ভেতরে মেনু তালিকা বদলায়।
// না লিখলে: অ্যাডমিন মেনু পরিচালনা করতে পারবে না।
// শব্দ না লিখলে: StatefulWidget না হলে নতুন খাবার যোগ করলে স্ক্রিনে সাথে সাথে আসত না।
// পরিবর্তন করলে স্ক্রিনে কী হবে: Menu ট্যাব থাকবে না।
class MenuManagePage extends StatefulWidget {
  // কাজ: MenuManagePage-এর কনস্ট্যান্ট কনস্ট্রাক্টর।
  // শব্দ: const = অপরিবর্তনীয়; {super.key} = অপশনাল কী।
  // না লিখলে: const MenuManagePage() হিসেবে তৈরি করা যাবে না।
  // শব্দ না লিখলে: const বাদ দিলে মেমোরি অপ্টিমাইজেশন কমবে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: দৃশ্যমান পরিবর্তন হয় না।
  const MenuManagePage({super.key});

  // কাজ: প্যারেন্ট ক্লাসের createState() ওভাররাইড করে।
  @override
  // কাজ: MenuManagePage-এর স্টেট অবজেক্ট (_MenuManagePageState) তৈরি করে।
  // শব্দ: State<MenuManagePage> = স্টেটের ধরন; createState() = স্টেট তৈরির মেথড।
  // না লিখলে: কম্পাইল এরর হবে।
  // শব্দ না লিখলে: => বাদ দিলে রিটার্ন এরর হবে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: পেজ কাজ করবে না।
  State<MenuManagePage> createState() => _MenuManagePageState();
}

// কাজ: হলের মেনু তালিকা লোড, ডায়ালগের মাধ্যমে এডিট এবং অ্যাভেইলেবিলিটি সুইচ পরিচালনা করে।
// শব্দ: class _MenuManagePageState = প্রাইভেট স্টেট ক্লাস; extends State<MenuManagePage> = MenuManagePage-এর স্টেট।
// না লিখলে: মেনুর ডেটা ও এডিট লজিক রাখার জায়গা থাকবে না।
// শব্দ না লিখলে: extends State<MenuManagePage> বাদ দিলে setState ও context পাওয়া যাবে না।
// পরিবর্তন করলে স্ক্রিনে কী হবে: কাজ করবে না।
class _MenuManagePageState extends State<MenuManagePage> {
  // কাজ: সার্ভার থেকে আসা নিজের হলের খাবারের তালিকা ধরে রাখে।
  // শব্দ: List = তালিকা টাইপ; menu = [] = শুরুতে খালি তালিকা।
  // না লিখলে: মেনু স্টোর করা যাবে না।
  // শব্দ না লিখলে: = [] না দিলে নাল এরর হবে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: স্ক্রিন খালি থাকবে।
  List menu = [];

  // কাজ: প্যারেন্ট ক্লাসের initState() ওভাররাইড করে।
  @override
  // কাজ: পেজ খোলার সাথে সাথে মেনু লোড শুরু করে।
  // শব্দ: void initState() = প্রারম্ভিক মেথড; load() = মেনু আনার ফাংশন।
  // না লিখলে: শুরুতে খাবার লোড হবে না।
  // শব্দ না লিখলে: super.initState() বাদ দিলে রানটাইম এরর দেবে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: তালিকা খালি দেখাবে।
  void initState() {
    super.initState();
    load();
  }

  // কাজ: GET /menu কল করে নিজের হলের মেনু তালিকা আনে।
  // শব্দ: Future<void> = অ্যাসিঙ্ক ফাংশন; load() = নাম; async = await ব্যবহারযোগ্য।
  // না লিখলে: সার্ভার থেকে মেনু আনা যাবে না।
  // শব্দ না লিখলে: async বাদ দিলে await Api.call কাজ করবে না।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: নতুন বা পরিবর্তিত আইটেম দেখাবে না।
  Future<void> load() async {
    try {
      // কাজ: সার্ভারে GET /menu রিকোয়েস্ট পাঠায়।
      // শব্দ: final m = মেনু তালিকা; await Api.call('GET', '/menu') = অপেক্ষা করে ডেটা আনা।
      // না লিখলে: ডেটা আসবে না।
      // শব্দ না লিখলে: await বাদ দিলে Future অবজেক্ট রিটার্ন হতো।
      // পরিবর্তন করলে স্ক্রিনে কী হবে: তালিকা খালি থাকবে।
      final m = await Api.call('GET', '/menu');
      // কাজ: পেজ স্ক্রিনে থাকলে menu আপডেট করে UI পুনরায় আঁকে।
      // শব্দ: if (mounted) = পেজ সক্রিয় আছে; setState(() => menu = m) = তালিকা সেট।
      // না লিখলে: ডেটা এলেও স্ক্রিনে দেখাবে না।
      // শব্দ না লিখলে: setState না দিলে স্ক্রিন আপডেট হবে না।
      // পরিবর্তন করলে স্ক্রিনে কী হবে: পুরোনো তালিকা থেকেই যেত।
      if (mounted) setState(() => menu = m);
    } catch (_) {}
  }

  // কাজ: নতুন খাবার যোগ (item == null) অথবা আগের খাবার এডিট/ডিলিট করার ডায়ালগ খোলে।
  // শব্দ: Future<void> edit([Map? item]) async = অপশনাল item প্যারামিটারসহ এডিট ফাংশন।
  // না লিখলে: '+' বাটনে বা আইটেমে চাপলে কিছুই হবে না।
  // শব্দ না লিখলে: '[Map? item]' না দিলে নতুন খাবার যোগ করার সময় null পাঠানো যেত না।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: মেনু যোগ বা এডিট করা যাবে না।
  Future<void> edit([Map? item]) async {
    // কাজ: খাবারের নাম লেখার কন্ট্রোলার (এডিট হলে আগের নাম বসে)।
    // শব্দ: final n = টেক্সট কন্ট্রোলার; item?['name'] = নাল-সেফ উপায়ে আগের নাম।
    // না লিখলে: নাম ইনপুট নেওয়া যাবে না।
    // শব্দ না লিখলে: '?' বাদ দিলে নতুন যোগের সময় (item == null) ক্র্যাশ করত।
    // পরিবর্তন করলে স্ক্রিনে কী হবে: বক্স ফাঁকা থাকবে।
    final n = TextEditingController(text: item?['name']);

    // কাজ: ক্যাটাগরির কন্ট্রোলার (নতুন হলে ডিফল্ট 'Meals')।
    // শব্দ: final c = টেক্সট কন্ট্রোলার; item?['category'] ?? 'Meals' = না থাকলে 'Meals'।
    // না লিখলে: ক্যাটাগরি ইনপুট নেওয়া যাবে না।
    // শব্দ না লিখলে: ?? 'Meals' না দিলে নতুন আইটেমে বক্স খালি থাকত।
    // পরিবর্তন করলে স্ক্রিনে কী হবে: 'Meals' বদলে 'ভাত' দিলে নতুন আইটেমে সেটি ডিফল্ট দেখাবে।
    final c = TextEditingController(text: item?['category'] ?? 'Meals');

    // কাজ: দামের কন্ট্রোলার।
    // শব্দ: final p = টেক্সট কন্ট্রোলার; item?['price']?.toString() = সংখ্যাকে টেক্সটে রূপান্তর।
    // না লিখলে: দাম ইনপুট নেওয়া যাবে না।
    // শব্দ না লিখলে: toString() না দিলে সংখ্যা সরাসরি TextEditingController-এ বসত না।
    // পরিবর্তন করলে স্ক্রিনে কী হবে: দাম ফাঁকা থাকবে।
    final p = TextEditingController(text: item?['price']?.toString());

    // কাজ: নাম, ক্যাটাগরি ও দামসহ AlertDialog দেখিয়ে Save/Cancel/Delete সিদ্ধান্ত নেয়।
    // শব্দ: await showDialog<bool> = পপ-আপ থেকে true/false নেওয়া; AlertDialog = ডায়ালগ বক্স।
    // না লিখলে: ফর্ম পপ-আপ আসবে না।
    // শব্দ না লিখলে: await বাদ দিলে ইউজার Save চাপার আগেই কোড নিচে চলে যেত।
    // পরিবর্তন করলে স্ক্রিনে কী হবে: এডিট করা যাবে না।
    final ok = await showDialog<bool>(
      context: context,
      builder: (d) => AlertDialog(
        // কাজ: নতুন হলে 'Add' এবং পুরোনো আইটেম হলে 'Edit' শিরোনাম দেখায়।
        // শব্দ: title = শিরোনাম; item == null ? 'Add' : 'Edit' = শর্তসাপেক্ষ লেখা।
        // না লিখলে: ডায়ালগের শিরোনাম থাকবে না।
        // শব্দ না লিখলে: Text বাদ দিলে এরর হবে।
        // পরিবর্তন করলে স্ক্রিনে কী হবে: লেখা বাংলায় দিলে পপ-আপ শিরোনাম বাংলা হবে।
        title: Text(item == null ? 'Add' : 'Edit'),

        // কাজ: ৩টি টেক্সট ইনপুট বক্স উপর-নিচ সাজিয়ে দেখায়।
        // শব্দ: content: Column(mainAxisSize: MainAxisSize.min) = সর্বনিম্ন উচ্চতার কলাম; TextField = ইনপুট বক্স।
        // না লিখলে: ইনপুট বক্স থাকবে না।
        // শব্দ না লিখলে: mainAxisSize.min না দিলে ডায়ালগ পুরো স্ক্রিন জুড়ে লম্বা হয়ে যেত!
        // পরিবর্তন করলে স্ক্রিনে কী হবে: labelText বদলালে বক্সের উপরের লেখা বদলাবে।
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: n, decoration: const InputDecoration(labelText: 'Name')),
          TextField(controller: c, decoration: const InputDecoration(labelText: 'Category')),
          TextField(controller: p, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Price')),
        ]),

        // কাজ: Delete (এডিট মোডে), Cancel ও Save বাটন দেখায়।
        // শব্দ: actions = ডায়ালগের নিচের বাটন তালিকা।
        // না লিখলে: সেভ বা বাতিল করার বাটন থাকবে না।
        // শব্দ না লিখলে: actions বাদ দিলে ব্যাক বাটন ছাড়া বের হওয়া যেত না।
        // পরিবর্তন করলে স্ক্রিনে কী হবে: ডায়ালগ থেকে কাজ সম্পন্ন করা যাবে না।
        actions: [
          // কাজ: পুরোনো আইটেম হলে Delete বাটন দেখায় যা চাপলে DELETE /menu/:id কল করে আইটেম মুছে দেয়।
          // শব্দ: if (item != null) = এডিট মোডে থাকলে; DELETE /menu/${item['id']} = মুছে ফেলার API; d.mounted = ডায়ালগ আছে।
          // না লিখলে: মেনু থেকে খাবার ডিলিট করা যাবে না।
          // শব্দ না লিখলে: Navigator.pop(d, false) না দিলে ডিলিটের পরও ডায়ালগ খোলা থাকত।
          // পরিবর্তন করলে স্ক্রিনে কী হবে: লেখা বদলালে বাটনের টেক্সট বদলাবে।
          if (item != null) TextButton(onPressed: () async { await Api.call('DELETE', '/menu/${item['id']}'); if (d.mounted) Navigator.pop(d, false); }, child: const Text('Delete')),

          // কাজ: পরিবর্তন না করে ডায়ালগ বন্ধ করে।
          // শব্দ: TextButton = টেক্সট বাটন; Navigator.pop(d, false) = false ফেরত দিয়ে বন্ধ; 'Cancel' = লেখা।
          // না লিখলে: ক্যান্সেল বাটন থাকবে না।
          // শব্দ না লিখলে: false না দিলে ডায়ালগ বন্ধ হতো না।
          // পরিবর্তন করলে স্ক্রিনে কী হবে: বাটনের লেখা বদলাবে।
          TextButton(onPressed: () => Navigator.pop(d, false), child: const Text('Cancel')),

          // কাজ: সম্মতি দিয়ে (true) ডায়ালগ বন্ধ করে যাতে সেভ হয়।
          // শব্দ: FilledButton = মূল বাটন; Navigator.pop(d, true) = true ফেরত দিয়ে বন্ধ; 'Save' = লেখা।
          // না লিখলে: Save বাটন থাকবে না।
          // শব্দ না লিখলে: true না দিলে নিচের সেভ লজিক চলত না।
          // পরিবর্তন করলে স্ক্রিনে কী হবে: বাটনের লেখা বদলাবে।
          FilledButton(onPressed: () => Navigator.pop(d, true), child: const Text('Save')),
        ],
      ),
    );

    // কাজ: Save না চাপলে বা নাম খালি থাকলে ডিলিট/পরিবর্তন রিফ্রেশ করে ফিরে যায়।
    // শব্দ: if (ok != true || n.text.trim().isEmpty) return load() = শর্ত না মিললে শুধু রিলোড।
    // না লিখলে: খালি নামের আইটেম সেভ হতে পারত।
    // শব্দ না লিখলে: return load() না দিয়ে শুধু return দিলে Delete করার পর তালিকা রিফ্রেশ হতো না!
    // পরিবর্তন করলে স্ক্রিনে কী হবে: ডিলিটের পর তালিকা আপডেট নিশ্চিত করে।
    if (ok != true || n.text.trim().isEmpty) return load();

    // কাজ: সার্ভারে পাঠানোর জন্য ম্যাপ তৈরি করে (দাম সংখ্যা না হলে ০)।
    // শব্দ: final body = ডেটা ম্যাপ; double.tryParse(p.text) ?? 0 = নিরাপদ সংখ্যা রূপান্তর।
    // না লিখলে: API-তে পাঠানোর ডেটা থাকবে না।
    // শব্দ না লিখলে: '?? 0' না দিলে ভুল দামে null গিয়ে সার্ভার এরর দিত।
    // পরিবর্তন করলে স্ক্রিনে কী হবে: নতুন আইটেম ডিফল্ট available: true থাকে।
    final body = {'name': n.text.trim(), 'category': c.text.trim(), 'price': double.tryParse(p.text) ?? 0, 'available': item?['available'] != 0};

    try {
      // কাজ: নতুন আইটেম হলে POST /menu এবং এডিট হলে PUT /menu/:id কল করে।
      // শব্দ: await = অপেক্ষা; item == null ? POST : PUT = তৈরি নাকি আপডেট নির্বাচন।
      // না লিখলে: পরিবর্তন সার্ভারে সেভ হবে না।
      // শব্দ না লিখলে: await বাদ দিলে সেভ হওয়ার আগেই নিচের load() চলে পুরোনো তালিকা আনত।
      // পরিবর্তন করলে স্ক্রিনে কী হবে: স্ক্রিন রিলোড করলেই হারিয়ে যেত।
      await (item == null ? Api.call('POST', '/menu', body) : Api.call('PUT', '/menu/${item['id']}', body));
    } catch (e) {
      // কাজ: সেভ করতে এরর হলে নিচে টোস্ট দেখায়।
      // শব্দ: catch (e) = এরর ধরা; toast(context, '$e') = বার্তা দেখানো।
      // না লিখলে: ব্যর্থ হলে কারণ জানা যাবে না।
      // শব্দ না লিখলে: mounted চেক না করলে ক্র্যাশ হতে পারে।
      // পরিবর্তন করলে স্ক্রিনে কী হবে: নীরব ব্যর্থতা।
      if (mounted) toast(context, '$e');
    }

    // কাজ: তালিকা পুনরায় লোড করে স্ক্রিন আপডেট করে।
    // শব্দ: load() = মেনু আনার ফাংশন।
    // না লিখলে: নতুন আইটেম সাথে সাথে স্ক্রিনে আসবে না।
    // শব্দ না লিখলে: '()' বাদ দিলে ফাংশন কল হবে না।
    // পরিবর্তন করলে স্ক্রিনে কী হবে: ম্যানুয়ালি পেজ ছাড়তে হতো।
    load();
  }

  // কাজ: ডানপাশের সুইচ অন/অফ করলে সাথে সাথেই খাবারটি Available বা Sold out হিসেবে সার্ভারে আপডেট করে।
  // শব্দ: Future<void> toggle(Map m, bool v) async = সুইচ পরিবর্তনের ফাংশন; PUT /menu/${m['id']} = আপডেট কল।
  // না লিখলে: সুইচ টগল করলে কাজ করবে না।
  // শব্দ না লিখলে: load() না দিলে স্ক্রিনের সুইচ আগের জায়গায় ফিরে যেত।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: স্টক শেষ হলে খাবার বন্ধ করা যাবে না।
  Future<void> toggle(Map m, bool v) async {
    await Api.call('PUT', '/menu/${m['id']}', {'name': m['name'], 'category': m['category'], 'price': m['price'], 'available': v});
    load();
  }

  // কাজ: প্যারেন্ট ক্লাসের build() ওভাররাইড করে।
  @override
  // কাজ: নিচে ডানদিকে ভাসমান '+' বাটন ও সুইচসহ মেনু তালিকা তৈরি করে।
  // শব্দ: Widget build(BuildContext context) = স্ক্রিন তৈরির মেথড; Scaffold = মূল কাঠামো।
  // না লিখলে: পেজ রেন্ডার হবে না।
  // শব্দ না লিখলে: context বাদ দিলে build এরর দেবে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: স্ক্রিন খালি থাকবে।
  Widget build(BuildContext context) => Scaffold(
        // কাজ: নতুন খাবার যোগ করার ভাসমান '+' বাটন।
        // শব্দ: floatingActionButton = ভাসমান বাটন; FloatingActionButton = গোল বাটন; Icons.add = '+' আইকন; edit() = নতুন যোগ।
        // না লিখলে: নতুন খাবার যোগ করার বাটন থাকবে না।
        // শব্দ না লিখলে: onPressed: () => edit() না দিলে বাটনে চাপলে কিছুই হতো না।
        // পরিবর্তন করলে স্ক্রিনে কী হবে: আইকন বদলালে প্রতীক বদলাবে।
        floatingActionButton: FloatingActionButton(onPressed: () => edit(), child: const Icon(Icons.add)),

        // কাজ: নিচে ৮০ পিক্সেল ফাঁকাসহ মেনু তালিকা দেখায় যাতে '+' বাটনে শেষ আইটেম ঢাকা না পড়ে।
        // শব্দ: body = মূল অংশ; ListView = স্ক্রলযোগ্য তালিকা; padding: EdgeInsets.only(bottom: 80) = নিচে ৮০ পিক্সেল ফাঁকা।
        // না লিখলে: খাবার স্ক্রল করা যাবে না।
        // শব্দ না লিখলে: bottom: 80 না দিলে শেষ খাবারের সুইচ '+' বাটনের নিচে ঢাকা পড়ত!
        // পরিবর্তন করলে স্ক্রিনে কী হবে: স্ক্রলযোগ্য তালিকা তৈরি হয়।
        body: ListView(padding: const EdgeInsets.only(bottom: 80), children: [
          for (final m in menu)
            // কাজ: খাবারের নাম, ক্যাটাগরি ও দাম দেখায়; সারিতে চাপলে edit() খোলে এবং ডানে Switch থাকে।
            // শব্দ: ListTile = তালিকা সারি; onTap: () => edit(m) = এডিট; Switch(value: m['available'] == 1) = স্টক সুইচ।
            // না লিখলে: মেনু আইটেম দেখাবে না।
            // শব্দ না লিখলে: Switch বাদ দিলে দ্রুত স্টক অন/অফ করা যেত না।
            // পরিবর্তন করলে স্ক্রিনে কী হবে: activeColor দিলে সুইচের রঙ বদলানো যাবে।
            ListTile(
              title: Text(m['name']),
              subtitle: Text('${m['category']} • ${taka(m['price'])}'),
              onTap: () => edit(m),
              trailing: Switch(value: m['available'] == 1, onChanged: (v) => toggle(m, v)),
            ),
        ]),
      );
}
