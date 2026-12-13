// কাজ: Material UI উইজেটগুলো (Column, ListView, TextField, FilledButton, ListTile) ইমপোর্ট করে।
// শব্দ: import = অন্য লাইব্রেরি আনা; package:flutter/material.dart = ফ্লাটারের বিল্ট-ইন UI প্যাকেজ।
// না লিখলে: Day Close পেজের কোনো UI উইজেট চিনতে পারবে না (কম্পাইল এরর)।
// শব্দ না লিখলে: 'package:' বা ';' বাদ দিলে সিনট্যাক্স এরর হবে।
// পরিবর্তন করলে স্ক্রিনে কী হবে: Material উইজেটগুলো কাজ করবে না।
import 'package:flutter/material.dart';

// কাজ: GET এবং POST /admin/dayclose কল করার জন্য api.dart ইমপোর্ট করে।
// শব্দ: '../../api.dart' = দুই ধাপ উপরের api.dart ফাইল।
// না লিখলে: Api.call() পাওয়া যাবে না।
// শব্দ না লিখলে: '../../' পাথ বাদ দিলে ফাইল খুঁজে পাবে না।
// পরিবর্তন করলে স্ক্রিনে কী হবে: দিন শেষের রান্না ও অপচয়ের হিসাব আনা বা সেভ করা যাবে না।
import '../../api.dart';

// কাজ: বার্তা দেখানোর toast() হেল্পারের জন্য common.dart ইমপোর্ট করে।
// শব্দ: '../../common.dart' = সাধারণ হেল্পার ফাইল।
// না লিখলে: toast() কল করলে এরর দেবে।
// শব্দ না লিখলে: কোটেশন বাদ দিলে সিনট্যাক্স এরর হবে।
// পরিবর্তন করলে স্ক্রিনে কী হবে: সেভ সফল বা এরর হলে নিচে বার্তা দেখাবে না।
import '../../common.dart';

// কাজ: দিনশেষে প্রতি খাবারের মোট রান্না (Cooked) লিখলে সিস্টেম বিক্রি (Sold) ও নষ্ট (Wasted = Cooked - Sold) হিসাব করে সেভ করার পেজ।
// শব্দ: class DayClosePage = ক্লাসের নাম; extends StatefulWidget = যার ভেতরে ইনপুট ও হিসাব বদলায়।
// না লিখলে: অ্যাডমিন খাবারের অপচয়ের হিসাব রাখতে পারবে না।
// শব্দ না লিখলে: StatefulWidget না হলে টাইপ করার সাথে সাথে লাইভ Wasted হিসাব দেখানো যেত না।
// পরিবর্তন করলে স্ক্রিনে কী হবে: Day Close ট্যাব থাকবে না।
class DayClosePage extends StatefulWidget {
  // কাজ: DayClosePage-এর কনস্ট্যান্ট কনস্ট্রাক্টর।
  // শব্দ: const = অপরিবর্তনীয়; {super.key} = অপশনাল কী।
  // না লিখলে: const DayClosePage() হিসেবে তৈরি করা যাবে না।
  // শব্দ না লিখলে: const বাদ দিলে মেমোরি অপ্টিমাইজেশন কমবে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: দৃশ্যমান পরিবর্তন হয় না।
  const DayClosePage({super.key});

  // কাজ: প্যারেন্ট ক্লাসের createState() ওভাররাইড করে।
  @override
  // কাজ: DayClosePage-এর স্টেট অবজেক্ট (_DayClosePageState) তৈরি করে।
  // শব্দ: State<DayClosePage> = স্টেটের ধরন; createState() = স্টেট তৈরির মেথড।
  // না লিখলে: কম্পাইল এরর হবে।
  // শব্দ না লিখলে: => বাদ দিলে রিটার্ন এরর হবে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: পেজ কাজ করবে না।
  State<DayClosePage> createState() => _DayClosePageState();
}

// কাজ: আজকের তারিখ, আইটেম তালিকা, প্রতিটি খাবারের Cooked ইনপুট বক্স ও সেভ স্টেট পরিচালনা করে।
// শব্দ: class _DayClosePageState = প্রাইভেট স্টেট ক্লাস; extends State<DayClosePage> = DayClosePage-এর স্টেট।
// না লিখলে: ইনপুট বক্স ও সেভ লজিক থাকবে না।
// শব্দ না লিখলে: extends State<DayClosePage> বাদ দিলে setState ও context পাওয়া যাবে না।
// পরিবর্তন করলে স্ক্রিনে কী হবে: কাজ করবে না।
class _DayClosePageState extends State<DayClosePage> {
  // কাজ: আজকের তারিখ স্ট্রিং হিসেবে ধরে রাখে।
  // শব্দ: String = টেক্সট; day = '' = শুরুতে খালি।
  // না লিখলে: উপরে কোন দিনের হিসাব হচ্ছে দেখাবে না।
  // শব্দ না লিখলে: = '' না দিলে নাল-সেফটি এরর হবে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: তারিখ ফাঁকা থাকবে।
  String day = '';

  // কাজ: আজকের সব খাবারের তালিকা (id, name, sold, cooked) ধরে রাখে।
  // শব্দ: List = তালিকা টাইপ; items = [] = শুরুতে খালি তালিকা।
  // না লিখলে: আইটেম স্টোর করা যাবে না।
  // শব্দ না লিখলে: = [] না দিলে নাল এরর হবে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: তালিকা খালি দেখাবে।
  List items = [];

  // কাজ: প্রতিটি খাবারের ID অনুযায়ী আলাদা TextEditingController রাখে যাতে প্রতিটির Cooked মান আলাদা থাকে।
  // শব্দ: final ctrls = <int, TextEditingController>{} = আইডি-ভিত্তিক কন্ট্রোলার ম্যাপ।
  // না লিখলে: প্রতিটি বক্সের লেখা আলাদা করে পড়া যাবে না।
  // শব্দ না লিখলে: <int, TextEditingController> বাদ দিলে টাইপ সেফটি থাকবে না।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: সব বক্সে একই মান বসে যেত।
  final ctrls = <int, TextEditingController>{};

  // কাজ: সেভ করার সময় বাটন নিষ্ক্রিয় রাখতে true হয়।
  // শব্দ: bool = সত্য/মিথ্যা; busy = ব্যস্ত ফ্ল্যাগ; = false = শুরুতে ব্যস্ত নয়।
  // না লিখলে: Save বাটনে ডাবল-ক্লিক হতে পারে।
  // শব্দ না লিখলে: = false না দিলে নাল-সেফটি এরর হবে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: বাটন সবসময় সক্রিয় থাকবে।
  bool busy = false;

  // কাজ: প্যারেন্ট ক্লাসের initState() ওভাররাইড করে।
  @override
  // কাজ: ট্যাব খোলার সাথে সাথে আজকের ডে-ক্লোজ ডেটা লোড করে।
  // শব্দ: void initState() = প্রারম্ভিক মেথড; load() = ডেটা আনার ফাংশন।
  // না লিখলে: পেজ খালি দেখাবে।
  // শব্দ না লিখলে: super.initState() বাদ দিলে রানটাইম এরর দেবে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: ডেটা আসবে না।
  void initState() {
    super.initState();
    load();
  }

  // কাজ: GET /admin/dayclose থেকে আজকের তারিখ, প্রতিটি খাবারের Sold সংখ্যা ও আগে সেভ করা Cooked আনে।
  // শব্দ: Future<void> = অ্যাসিঙ্ক ফাংশন; load() = নাম; async = await ব্যবহারযোগ্য।
  // না লিখলে: আজকে কতগুলো বিক্রি হয়েছে জানা যাবে না।
  // শব্দ না লিখলে: async বাদ দিলে await Api.call কাজ করবে না।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: আইটেম তালিকা ফাঁকা থাকবে।
  Future<void> load() async {
    try {
      // কাজ: সার্ভার থেকে ডেটা আনে।
      // শব্দ: final d = প্রাপ্ত ম্যাপ; await Api.call('GET', '/admin/dayclose') = GET কল।
      // না লিখলে: ডেটা আসবে না।
      // শব্দ না লিখলে: await বাদ দিলে d['items'] পড়া যাবে না।
      // পরিবর্তন করলে স্ক্রিনে কী হবে: স্ক্রিন খালি থাকবে।
      final d = await Api.call('GET', '/admin/dayclose');

      // কাজ: প্রতিটি আইটেমের জন্য আগে সেভ করা Cooked মানসহ কন্ট্রোলার তৈরি করে (থাকলে পুরোনোটাই রাখে)।
      // শব্দ: for (final i in d['items']) = লুপ; ctrls.putIfAbsent = না থাকলে নতুন কন্ট্রোলার যোগ।
      // না লিখলে: ইনপুট বক্সগুলো তৈরি হবে না।
      // শব্দ না লিখলে: putIfAbsent না দিয়ে সরাসরি বসালে রিলোডের সময় ইউজারের টাইপ করা লেখা মুছে যেত।
      // পরিবর্তন করলে স্ক্রিনে কী হবে: টাইপ করা যাবে না।
      for (final i in d['items']) {
        ctrls.putIfAbsent(i['id'], () => TextEditingController(text: i['cooked']?.toString() ?? ''));
      }

      // কাজ: তারিখ ও আইটেম তালিকা সেট করে স্ক্রিন আপডেট করে।
      // শব্দ: if (mounted) = পেজ সক্রিয় আছে; setState = UI আপডেট; day = d['day']; items = d['items']।
      // না লিখলে: স্ক্রিনে খাবার দেখাবে না।
      // শব্দ না লিখলে: setState না দিলে স্ক্রিন ফাঁকাই থেকে যেত।
      // পরিবর্তন করলে স্ক্রিনে কী হবে: খালি থাকবে।
      if (mounted) setState(() { day = d['day']; items = d['items']; });
    } catch (e) {
      // কাজ: লোড ব্যর্থ হলে টোস্ট দেখায়।
      // শব্দ: catch (e) = এরর ধরা; toast(context, '$e') = বার্তা দেখানো।
      // না লিখলে: এরর হলে বোঝা যাবে না।
      // শব্দ না লিখলে: mounted চেক না করলে ক্র্যাশ হতে পারে।
      // পরিবর্তন করলে স্ক্রিনে কী হবে: নীরব ব্যর্থতা।
      if (mounted) toast(context, '$e');
    }
  }

  // কাজ: প্রতিটি খাবারের লেখা Cooked সংখ্যা POST /admin/dayclose-এ পাঠিয়ে সেভ করে।
  // শব্দ: Future<void> = অ্যাসিঙ্ক ফাংশন; save() = সেভ ফাংশন; async = অপেক্ষাযোগ্য।
  // না লিখলে: 'Save day closing' বাটন কাজ করবে না।
  // শব্দ না লিখলে: async বাদ দিলে await কাজ করবে না।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: হিসাব সার্ভারে সংরক্ষণ হবে না।
  Future<void> save() async {
    // কাজ: লোডিং শুরু করতে busy = true করে।
    // শব্দ: setState(() => busy = true) = বাটন ডিসেবল করা।
    // না লিখলে: ডাবল সাবমিট হতে পারে।
    // শব্দ না লিখলে: setState না দিলে বাটন ধূসর হবে না।
    // পরিবর্তন করলে স্ক্রিনে কী হবে: বাটন ডিসেবল হবে না।
    setState(() => busy = true);

    try {
      // কাজ: প্রতিটি খাবারের ID ও Cooked মান (খালি হলে null) সার্ভারে পাঠায় (cooked < sold হলে সার্ভার এরর দেবে)।
      // শব্দ: await Api.call('POST', '/admin/dayclose', {...}) = POST কল; int.tryParse = সংখ্যা রূপান্তর।
      // না লিখলে: সার্ভারে ডেটা সেভ হবে না।
      // শব্দ না লিখলে: isEmpty ? null না দিলে খালি বক্সে 0 বা এরর চলে যেত।
      // পরিবর্তন করলে স্ক্রিনে কী হবে: শুধু স্ক্রিনে থাকলে চলবে না।
      await Api.call('POST', '/admin/dayclose', {
        'items': [for (final i in items) {'id': i['id'], 'cooked': ctrls[i['id']]!.text.trim().isEmpty ? null : int.tryParse(ctrls[i['id']]!.text.trim())}],
      });

      // কাজ: সফল হলে নিচে 'Day closing saved' টোস্ট দেখায়।
      // শব্দ: if (mounted) = পেজ আছে; toast(context, 'Day closing saved') = সফল বার্তা।
      // না লিখলে: সেভ হয়েছে কিনা অ্যাডমিন বুঝতে পারবে না।
      // শব্দ না লিখলে: mounted চেক না করলে ক্র্যাশ হতে পারে।
      // পরিবর্তন করলে স্ক্রিনে কী হবে: লেখা বদলালে টোস্ট মেসেজ বদলাবে।
      if (mounted) toast(context, 'Day closing saved');
    } catch (e) {
      // কাজ: cooked < sold বা অন্য এরর হলে সার্ভারে পাওয়া এরর বার্তা দেখায়।
      // শব্দ: catch (e) = এরর ধরা; toast(context, '$e') = এরর বার্তা দেখানো।
      // না লিখলে: ভুল সংখ্যা দিলে কারণ দেখাবে না।
      // শব্দ না লিখলে: catch না করলে অ্যাপ ক্র্যাশ করত।
      // পরিবর্তন করলে স্ক্রিনে কী হবে: ইউজার বুঝবে না কেন সেভ হলো না।
      if (mounted) toast(context, '$e');
    }

    // কাজ: সেভ শেষে বাটন আবার সক্রিয় করে।
    // শব্দ: if (mounted) setState(() => busy = false) = বাটন চালু করা।
    // না লিখলে: বাটন চিরতরে আটকে থাকত।
    // শব্দ না লিখলে: setState না দিলে আর সেভ করা যেত না।
    // পরিবর্তন করলে স্ক্রিনে কী হবে: পুনরায় সেভ করা যাবে।
    if (mounted) setState(() => busy = false);
  }

  // কাজ: প্যারেন্ট ক্লাসের build() ওভাররাইড করে।
  @override
  // কাজ: উপরে নির্দেশনা, মাঝে খাবারের তালিকা (লাইভ Sold ও Wasted হিসাব + Cooked বক্স) এবং নিচে Save বাটন আঁকে।
  // শব্দ: Widget build(BuildContext context) = স্ক্রিন তৈরির মেথড; Column = উল্লম্ব বিন্যাস।
  // না লিখলে: পেজ রেন্ডার হবে না।
  // শব্দ না লিখলে: context বাদ দিলে build এরর দেবে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: স্ক্রিন খালি থাকবে।
  Widget build(BuildContext context) => Column(children: [
        // কাজ: ১২ পিক্সেল প্যাডিংয়ে আজকের তারিখ ও হিসাবের নিয়ম মাঝখানে দেখায়।
        // শব্দ: Padding(EdgeInsets.all(12)) = ফাঁকা; Text('Day closing — $day...') = নির্দেশনা; textAlign: TextAlign.center = মাঝখানে।
        // না লিখলে: কোন দিনের হিসাব ও কী করতে হবে তা উপরে লেখা থাকবে না।
        // শব্দ না লিখলে: textAlign.center না দিলে ২য় লাইন বামে সরে থাকত।
        // পরিবর্তন করলে স্ক্রিনে কী হবে: টেক্সট বাংলায় লিখলে নির্দেশনা বাংলায় দেখাবে।
        Padding(
          padding: const EdgeInsets.all(12),
          child: Text('Day closing — $day\nEnter the total quantity cooked today. Wasted = cooked − sold.', textAlign: TextAlign.center),
        ),

        // কাজ: খাবারের তালিকাকে মাঝের বাকি সব জায়গা দেয়।
        // শব্দ: Expanded = বাকি উল্লম্ব জায়গা নেওয়া; ListView = স্ক্রলযোগ্য তালিকা।
        // না লিখলে: Column-এর ভেতর ListView হাইট না পেয়ে ক্র্যাশ করবে।
        // শব্দ না লিখলে: Expanded বাদ দিলে লাল রানটাইম এরর দেখাবে।
        // পরিবর্তন করলে স্ক্রিনে কী হবে: স্ক্রিন ভেঙে যাবে।
        Expanded(
          child: ListView(children: [
            for (final i in items)
              // কাজ: প্রতিটি খাবারের নাম, নিচে Sold/Wasted এবং ডানদিকে Cooked লেখার বক্স দেখায়।
              // শব্দ: ListTile = তালিকা সারি উইজেট।
              // না লিখলে: খাবারের সারি তৈরি হবে না।
              // শব্দ না লিখলে: title বাদ দিলে খাবারের নাম দেখাবে না।
              // পরিবর্তন করলে স্ক্রিনে কী হবে: তালিকা খালি থাকবে।
              ListTile(
                // কাজ: খাবারের নাম দেখায়।
                // শব্দ: title = প্রধান লেখা; Text(i['name']) = খাবারের নাম।
                // না লিখলে: নাম দেখাবে না।
                // শব্দ না লিখলে: Text উইজেট না দিলে এরর হবে।
                // পরিবর্তন করলে স্ক্রিনে কী হবে: স্টাইল দিলে সাইজ বদলাবে।
                title: Text(i['name']),

                // কাজ: Cooked বক্সে টাইপ করার সাথে সাথেই নিচে 'Sold X • Wasted Y' লাইভ হিসাব দেখায়।
                // শব্দ: subtitle = নিচের লেখা; Builder = ইনলাইন বিল্ডার; int.tryParse = সংখ্যা পড়া; c >= i['sold'] = বৈধ কিনা।
                // না লিখলে: কতগুলো নষ্ট হলো তা সাথে সাথে দেখাবে না।
                // শব্দ না লিখলে: c >= i['sold'] না দিলে কম লিখলে ঋণাত্মক নষ্ট দেখাত!
                // পরিবর্তন করলে স্ক্রিনে কী হবে: টেক্সট স্টাইল দিলে রঙ বদলানো যাবে।
                subtitle: Builder(builder: (_) {
                  final c = int.tryParse(ctrls[i['id']]!.text.trim());
                  return Text('Sold ${i['sold']}${c != null && c >= i['sold'] ? '  •  Wasted ${c - i['sold']}' : ''}');
                }),

                // কাজ: ডানপাশে ৯০ পিক্সেল চওড়া সংখ্যার ইনপুট বক্স দেখায়; কিছু লিখলেই setState হয়ে Wasted আপডেট হয়।
                // শব্দ: trailing = ডানপাশ; SizedBox(width: 90) = প্রস্থ; TextField = ইনপুট; isDense: true = কম্প্যাক্ট; onChanged = লাইভ আপডেট।
                // না লিখলে: Cooked সংখ্যা টাইপ করার জায়গা থাকবে না।
                // শব্দ না লিখলে: SizedBox(width: 90) না দিলে ListTile-এ TextField প্রস্থ না পেয়ে ক্র্যাশ করত!
                // পরিবর্তন করলে স্ক্রিনে কী হবে: width: 90 বাড়ালে বক্সটি আরও চওড়া হবে; onChanged বাদ দিলে লাইভ Wasted আপডেট হবে না।
                trailing: SizedBox(
                  width: 90,
                  child: TextField(
                    controller: ctrls[i['id']],
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Cooked', border: OutlineInputBorder(), isDense: true),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
              ),
          ]),
        ),

        // কাজ: ফোনের নিচের বারের উপরে নিরাপদ জায়গায় পূর্ণ-প্রস্থের 'Save day closing' বাটন দেখায়।
        // শব্দ: SafeArea = সিস্টেম বার এড়ানো; Padding(EdgeInsets.all(12)) = ফাঁকা; SizedBox(width: double.infinity) = পূর্ণ প্রস্থ; FilledButton = বাটন।
        // না লিখলে: সেভ করার বাটন থাকবে না।
        // শব্দ না লিখলে: width: double.infinity না দিলে বাটনটি ছোট হয়ে মাঝখানে থাকত।
        // পরিবর্তন করলে স্ক্রিনে কী হবে: বাটনের লেখা বদলালে টেক্সট বদলাবে।
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: SizedBox(width: double.infinity, child: FilledButton(onPressed: busy ? null : save, child: const Text('Save day closing'))),
          ),
        ),
      ]);
}
