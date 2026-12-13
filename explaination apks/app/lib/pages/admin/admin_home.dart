// কাজ: ফ্লাটারের Material Design UI উইজেটগুলো (Scaffold, AppBar, NavigationBar, Column, IconData) ইমপোর্ট করে।
// শব্দ: import = অন্য লাইব্রেরি আনা; package:flutter/material.dart = ফ্লাটারের বিল্ট-ইন UI প্যাকেজ।
// না লিখলে: AdminHome স্ক্রিনের কোনো UI উইজেট চিনতে পারবে না (কম্পাইল এরর)।
// শব্দ না লিখলে: 'package:' বা ';' বাদ দিলে সিনট্যাক্স এরর হবে।
// পরিবর্তন করলে স্ক্রিনে কী হবে: Material নেভিগেশন বার কাজ করবে না।
import 'package:flutter/material.dart';

// কাজ: লগইন করা অ্যাডমিনের তথ্য (Api.user) ও রোল (Api.isAdministrative) পড়ার জন্য api.dart ইমপোর্ট করে।
// শব্দ: '../../api.dart' = দুই ধাপ উপরের ফোল্ডারের API ক্লাস ফাইল।
// না লিখলে: অ্যাডমিন 'serving' নাকি 'administrative' তা জানা যাবে না।
// শব্দ না লিখলে: '../../' পাথ বাদ দিলে ফাইল খুঁজে পাবে না।
// পরিবর্তন করলে স্ক্রিনে কী হবে: রোল অনুযায়ী ট্যাব আলাদা করা যাবে না।
import '../../api.dart';

// কাজ: লগআউট বাটনযুক্ত bar() ও appName ব্যবহারের জন্য common.dart ইমপোর্ট করে।
// শব্দ: '../../common.dart' = সাধারণ হেল্পার ফাইল।
// না লিখলে: bar(context, '') এবং appName পাওয়া যাবে না।
// শব্দ না লিখলে: কোটেশন বাদ দিলে সিনট্যাক্স এরর হবে।
// পরিবর্তন করলে স্ক্রিনে কী হবে: উপরের লগআউট বাটন কাজ করবে না।
import '../../common.dart';

// কাজ: Day Close ট্যাবের পেজ ইমপোর্ট করে।
// শব্দ: 'day_close_page.dart' = একই admin ফোল্ডারের ডে-ক্লোজ পেজ।
// না লিখলে: DayClosePage পাওয়া যাবে না।
// শব্দ না লিখলে: '.dart' বাদ দিলে ফাইল খুঁজে পাবে না।
// পরিবর্তন করলে স্ক্রিনে কী হবে: Administrative অ্যাডমিন দিন শেষের হিসাব দেখতে পারবে না।
import 'day_close_page.dart';

// কাজ: অ্যাডমিনের History/রিপোর্ট ট্যাবের পেজ ইমপোর্ট করে।
// শব্দ: 'history_page.dart' = একই admin ফোল্ডারের হিস্ট্রি পেজ।
// না লিখলে: AdminHistoryPage পাওয়া যাবে না।
// শব্দ না লিখলে: import কীওয়ার্ড বাদ দিলে এরর হবে।
// পরিবর্তন করলে স্ক্রিনে কী হবে: বিক্রির ইতিহাস দেখা যাবে না।
import 'history_page.dart';

// কাজ: মেনু পরিচালনার ট্যাবের পেজ ইমপোর্ট করে।
// শব্দ: 'menu_manage_page.dart' = একই admin ফোল্ডারের মেনু ম্যানেজ পেজ।
// না লিখলে: MenuManagePage পাওয়া যাবে না।
// শব্দ না লিখলে: কোটেশন বাদ দিলে সিনট্যাক্স এরর হবে।
// পরিবর্তন করলে স্ক্রিনে কী হবে: খাবার যোগ/এডিট/বন্ধ করা যাবে না।
import 'menu_manage_page.dart';

// কাজ: অর্ডার দেখা ও QR স্ক্যানের মূল Orders ট্যাবের পেজ ইমপোর্ট করে।
// শব্দ: 'orders_page.dart' = একই admin ফোল্ডারের অর্ডার পেজ।
// না লিখলে: OrdersPage পাওয়া যাবে না।
// শব্দ না লিখলে: '.dart' বাদ দিলে ফাইল খুঁজে পাবে না।
// পরিবর্তন করলে স্ক্রিনে কী হবে: অ্যাডমিন অর্ডার বা স্ক্যানার দেখতে পারবে না।
import 'orders_page.dart';

// কাজ: অ্যাডমিনের মূল হোম স্ক্রিন যা অ্যাডমিনের ধরন ('serving' বা 'administrative') অনুযায়ী ১টি বা ৪টি ট্যাব দেখায়।
// শব্দ: class AdminHome = ক্লাসের নাম; extends StatefulWidget = যার ভেতরে ট্যাবের অবস্থা বদলায়।
// না লিখলে: অ্যাডমিনের কোনো ড্যাশবোর্ড থাকবে না।
// শব্দ না লিখলে: StatefulWidget-এর বদলে StatelessWidget দিলে ট্যাবে চাপ দিলেও পেজ বদলাবে না।
// পরিবর্তন করলে স্ক্রিনে কী হবে: লগইনের পর অ্যাডমিন কোনো স্ক্রিনে যেতে পারবে না।
class AdminHome extends StatefulWidget {
  // কাজ: AdminHome-এর কনস্ট্যান্ট কনস্ট্রাক্টর; super.key প্যারেন্ট উইজেটে key পাঠায়।
  // শব্দ: const = অপরিবর্তনীয়; {super.key} = অপশনাল উইজেট কী।
  // না লিখলে: const AdminHome() হিসেবে তৈরি করা যাবে না।
  // শব্দ না লিখলে: const বাদ দিলে মেমোরি অপ্টিমাইজেশন কমবে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: দৃশ্যমান পরিবর্তন হয় না।
  const AdminHome({super.key});

  // কাজ: প্যারেন্ট ক্লাসের createState() ওভাররাইড করে।
  @override
  // কাজ: AdminHome-এর স্টেট অবজেক্ট (_AdminHomeState) তৈরি করে।
  // শব্দ: State<AdminHome> = স্টেটের ধরন; createState() = স্টেট তৈরির মেথড।
  // না লিখলে: কম্পাইল এরর হবে।
  // শব্দ না লিখলে: => বাদ দিলে রিটার্ন এরর হবে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: পেজ কাজ করবে না।
  State<AdminHome> createState() => _AdminHomeState();
}

// কাজ: কোন ট্যাব সক্রিয় আছে তা ধরে রাখে এবং রোল অনুযায়ী ট্যাবের তালিকা তৈরি করে।
// শব্দ: class _AdminHomeState = প্রাইভেট স্টেট ক্লাস; extends State<AdminHome> = AdminHome-এর স্টেট।
// না লিখলে: ট্যাব পরিবর্তন করা যাবে না।
// শব্দ না লিখলে: extends State<AdminHome> বাদ দিলে setState পাওয়া যাবে না।
// পরিবর্তন করলে স্ক্রিনে কী হবে: ট্যাব সুইচ হবে না।
class _AdminHomeState extends State<AdminHome> {
  // কাজ: বর্তমান নির্বাচিত ট্যাবের ইনডেক্স ধরে রাখে (০ মানে Orders)।
  // শব্দ: int = পূর্ণসংখ্যা; tab = ভেরিয়েবলের নাম; = 0 = প্রাথমিক মান শূন্য।
  // না লিখলে: কোন ট্যাব দেখানো হবে তা ঠিক করা যাবে না।
  // শব্দ না লিখলে: = 0 না দিলে নাল-সেফটি এরর দেবে।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: tab = 1 দিলে Administrative অ্যাডমিনের প্রথমেই Menu ট্যাব খুলবে।
  int tab = 0;

  // কাজ: প্যারেন্ট ক্লাসের build() ওভাররাইড করে।
  @override
  // কাজ: অ্যাডমিনের ক্যাটাগরি যাচাই করে AppBar, ট্যাবের কনটেন্ট ও নিচের NavigationBar আঁকে।
  // শব্দ: Widget build(BuildContext context) = স্ক্রিন তৈরির মেথড।
  // না লিখলে: স্ক্রিন রেন্ডার হবে না।
  // শব্দ না লিখলে: context বাদ দিলে bar(context, '') কাজ করবে না।
  // পরিবর্তন করলে স্ক্রিনে কী হবে: স্ক্রিন খালি থাকবে।
  Widget build(BuildContext context) {
    // কাজ: লগইন করা অ্যাডমিনের ইউজার ম্যাপ নেয়।
    // শব্দ: final u = ইউজার ম্যাপ; Api.user! = নন-নাল হিসেবে ইউজার ডেটা।
    // না লিখলে: হলের নাম পাওয়া যাবে না।
    // শব্দ না লিখলে: '!' বাদ দিলে u['hall_name'] নাল-সেফটি এরর দেবে।
    // পরিবর্তন করলে স্ক্রিনে কী হবে: উপরের হেডারে হলের নাম দেখানো যাবে না।
    final u = Api.user!;

    // কাজ: অ্যাডমিন Administrative কিনা তা বুলিয়ানে নেয় (Serving হলে false)।
    // শব্দ: final administrative = সত্য/মিথ্যা; Api.isAdministrative = রোল চেক গেটার।
    // না লিখলে: দুই ধরনের অ্যাডমিনকে আলাদা করা যাবে না।
    // শব্দ না লিখলে: final বাদ দিলেও চলবে।
    // পরিবর্তন করলে স্ক্রিনে কী হবে: Serving স্টাফও মেনু ও টাকার হিসাব দেখতে পেত।
    final administrative = Api.isAdministrative;

    // কাজ: ট্যাবের তালিকা তৈরি করে—Serving শুধু 'Orders' পায়; Administrative 'Menu', 'Day Close' ও 'History'-ও পায়।
    // শব্দ: final tabs = <(String, IconData, Widget)>[...] = টাপল লিস্ট; if (administrative) = শর্তসাপেক্ষ ট্যাব যোগ।
    // না লিখলে: ট্যাবের লিস্ট থাকবে না।
    // শব্দ না লিখলে: if (administrative) বাদ দিলে Serving স্টাফও সব ৪টি ট্যাব দেখবে।
    // পরিবর্তন করলে স্ক্রিনে কী হবে: ট্যাবের ক্রম বদলালে নিচের বারের আইকনগুলোর স্থান বদলাবে।
    final tabs = <(String, IconData, Widget)>[
      ('Orders', Icons.list_alt, const OrdersPage()),
      if (administrative) ('Menu', Icons.restaurant_menu, const MenuManagePage()),
      if (administrative) ('Day Close', Icons.fact_check, const DayClosePage()),
      if (administrative) ('History', Icons.bar_chart, const AdminHistoryPage()),
    ];

    // কাজ: AppBar, বডি ও নিচের NavigationBar সহ Scaffold রিটার্ন করে।
    // শব্দ: return Scaffold(...) = মূল পেজ কাঠামো।
    // না লিখলে: পেজ কাঠামো থাকবে না।
    // শব্দ না লিখলে: return বাদ দিলে ফাংশন থেকে কিছু ফেরত যাবে না।
    // পরিবর্তন করলে স্ক্রিনে কী হবে: এরর হবে।
    return Scaffold(
      // কাজ: উপরের অ্যাপবার তৈরি করে।
      // শব্দ: appBar = উপরের বার প্রপার্টি; AppBar = Material অ্যাপবার।
      // না লিখলে: হলের নাম ও লগআউট বাটন থাকবে না।
      // শব্দ না লিখলে: title বাদ দিলে উপরে শুধু ফাঁকা রঙিন বার দেখাবে।
      // পরিবর্তন করলে স্ক্রিনে কী হবে: উপরের বার গায়েব হবে।
      appBar: AppBar(
        // কাজ: বামে হলের নাম ও তার নিচে ছোট অক্ষরে 'Administrative' বা 'Serving' রোল ব্যাজ দেখায়।
        // শব্দ: title: Column(crossAxisAlignment: CrossAxisAlignment.start) = বাম ঘেঁষে ২ লাইন; fontSize: 17 ও 12।
        // না লিখলে: কোন হলের এবং কোন ধরনের অ্যাডমিন লগইন করেছে তা দেখাবে না।
        // শব্দ না লিখলে: CrossAxisAlignment.start না দিলে লেখা দুটি মাঝখানে থাকত।
        // পরিবর্তন করলে স্ক্রিনে কী হবে: fontSize বদলালে লেখার মাপ বদলাবে।
        title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(u['hall_name'] ?? appName, style: const TextStyle(fontSize: 17)),
          Text(administrative ? 'Administrative' : 'Serving', style: const TextStyle(fontSize: 12)),
        ]),

        // কাজ: common.dart-এর bar() থেকে ডানপাশের লগআউট বাটনটি ধার করে নেয়।
        // শব্দ: actions = AppBar-এর ডানপাশের বাটন; bar(context, '').actions = লগআউট বাটন লিস্ট।
        // না লিখলে: অ্যাডমিন অ্যাপ থেকে লগআউট করার বাটন থাকবে না।
        // শব্দ না লিখলে: .actions বাদ দিলে টাইপ এরর দেবে।
        // পরিবর্তন করলে স্ক্রিনে কী হবে: লগআউট করা যাবে না।
        actions: bar(context, '').actions,
      ),

      // কাজ: নির্বাচিত ট্যাবের ৩য় উপাদান (উইজেট পেজ) স্ক্রিনের মাঝখানে দেখায়।
      // শব্দ: body = মাঝের অংশ; tabs[tab].$3 = টাপলের ৩য় এলিমেন্ট (Widget)।
      // না লিখলে: মাঝখানে কোনো পেজ দেখাবে না।
      // শব্দ না লিখলে: '.$3' বাদ দিলে টাপলটি উইজেট না হওয়ায় এরর দেবে।
      // পরিবর্তন করলে স্ক্রিনে কী হবে: স্ক্রিন ফাঁকা থাকবে।
      body: tabs[tab].$3,

      // কাজ: Serving স্টাফের ১টি মাত্র ট্যাব থাকায় নিচের নেভিগেশন বার লুকিয়ে রাখে (null), Administrative-এর জন্য NavigationBar দেখায়।
      // শব্দ: bottomNavigationBar = নিচের বার; tabs.length < 2 ? null : NavigationBar(...) = শর্তসাপেক্ষ বার।
      // না লিখলে: Administrative অ্যাডমিন অন্য ট্যাবে যেতে পারবে না।
      // শব্দ না লিখলে: null চেক বাদ দিলে Serving স্টাফের নিচে ১টি ট্যাবসহ অপ্রয়োজনীয় বার দেখাত।
      // পরিবর্তন করলে স্ক্রিনে কী হবে: নিচের ট্যাব বার নিয়ন্ত্রিত হয়।
      bottomNavigationBar: tabs.length < 2
          ? null
          : NavigationBar(
              // কাজ: সক্রিয় ট্যাব হাইলাইট করে।
              // শব্দ: selectedIndex: tab = বর্তমান ট্যাব ইনডেক্স।
              // না লিখলে: ভুল ট্যাব হাইলাইট থাকবে।
              // শব্দ না লিখলে: selectedIndex বাদ দিলে ডিফল্ট ০ থাকবে।
              // পরিবর্তন করলে স্ক্রিনে কী হবে: হাইলাইট নড়বে না।
              selectedIndex: tab,

              // কাজ: ট্যাবে চাপলে tab ইনডেক্স বদলে স্ক্রিন রিফ্রেশ করে।
              // শব্দ: onDestinationSelected = ক্লিক ইভেন্ট; (i) => setState(() => tab = i) = স্টেট আপডেট।
              // না লিখলে: ট্যাবে চাপলে পেজ বদলাবে না।
              // শব্দ না লিখলে: setState না দিলে পেজ পরিবর্তন হবে না।
              // পরিবর্তন করলে স্ক্রিনে কী হবে: ট্যাব অচল থাকবে।
              onDestinationSelected: (i) => setState(() => tab = i),

              // কাজ: tabs তালিকা থেকে প্রতিটি ট্যাবের আইকন ও নাম দিয়ে NavigationDestination তৈরি করে।
              // শব্দ: destinations = ট্যাব তালিকা; t.$2 = আইকন; t.$1 = নাম।
              // না লিখলে: ট্যাবের আইকন ও নাম থাকবে না।
              // শব্দ না লিখলে: Icon(t.$2) না দিলে আইকন ছাড়া এরর দেবে।
              // পরিবর্তন করলে স্ক্রিনে কী হবে: নিচের ট্যাব বারের আইকন ও লেখা তৈরি হয়।
              destinations: [for (final t in tabs) NavigationDestination(icon: Icon(t.$2), label: t.$1)],
            ),
    );
  }
}
