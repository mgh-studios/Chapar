import 'package:flutter/material.dart';

void main() => runApp(const ChaparApp());

const purple = Color(0xFF9B5CFF);
const dark = Color(0xFF09070F);

class ChaparApp extends StatefulWidget {
  const ChaparApp({super.key});
  @override
  State<ChaparApp> createState() => _ChaparAppState();
}

class _ChaparAppState extends State<ChaparApp> {
  bool light = false;
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'CHAPAR | چاپار',
    theme: ThemeData(useMaterial3: true, brightness: light ? Brightness.light : Brightness.dark,
      colorScheme: ColorScheme.fromSeed(seedColor: purple, brightness: light ? Brightness.light : Brightness.dark),
      scaffoldBackgroundColor: light ? const Color(0xFFF5F1FA) : dark),
    home: MainScreen(light: light, onTheme: (v) => setState(() => light = v)),
  );
}

class StatusItem { String name, text; StatusItem(this.name, this.text); }
class BotItem { String name, description; BotItem(this.name, this.description); }

class MainScreen extends StatefulWidget {
  final bool light; final ValueChanged<bool> onTheme;
  const MainScreen({super.key, required this.light, required this.onTheme});
  @override State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int tab = 0;
  final statuses = <StatusItem>[StatusItem('Amirali7', 'سلام به چاپار 💜'), StatusItem('MGH Studios', 'به‌زودی خبرهای جدید!')];
  final bots = <BotItem>[BotItem('راهنمای چاپار', 'پاسخ‌گوی آزمایشی')];
  final messages = <String>['سلام! به چاپار خوش اومدی 👋', 'اینجا قراره راحت با هم در ارتباط باشیم.', 'به امید خدا، شروع یک مسیر بزرگ 💜'];
  final msg = TextEditingController();
  final status = TextEditingController();
  final botName = TextEditingController();
  final botDesc = TextEditingController();
  final bool isAdminDemo = true; // فقط برای پیش‌نمایش پنل؛ نقش واقعی باید از سرور تأیید شود.

  @override void dispose() { msg.dispose(); status.dispose(); botName.dispose(); botDesc.dispose(); super.dispose(); }

  void addStatus() {
    final value = status.text.trim(); if (value.isEmpty) return;
    setState(() { statuses.insert(0, StatusItem('وضعیت من', value)); status.clear(); });
    Navigator.pop(context);
  }
  void addBot() {
    final name = botName.text.trim(); if (name.isEmpty) return;
    setState(() { bots.add(BotItem(name, botDesc.text.trim().isEmpty ? 'ربات جدید' : botDesc.text.trim())); botName.clear(); botDesc.clear(); });
    Navigator.pop(context);
  }
  void showAddStatus() => showDialog(context: context, builder: (_) => AlertDialog(
    title: const Text('ثبت استاتوس'), content: TextField(controller: status, autofocus: true, maxLines: 3, decoration: const InputDecoration(hintText: 'امروز چه خبر؟')),
    actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('لغو')), FilledButton(onPressed: addStatus, child: const Text('انتشار'))]));
  void showCreateBot() => showDialog(context: context, builder: (_) => AlertDialog(
    title: const Text('ساخت بات جدید'), content: Column(mainAxisSize: MainAxisSize.min, children: [TextField(controller: botName, decoration: const InputDecoration(labelText: 'نام بات')), TextField(controller: botDesc, decoration: const InputDecoration(labelText: 'توضیحات'))]),
    actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('لغو')), FilledButton(onPressed: addBot, child: const Text('ساخت بات'))]));

  @override Widget build(BuildContext context) {
    final pages = [_chats(), _statuses(), _bots(), _profile()];
    return Scaffold(
      appBar: AppBar(title: Row(children: [Container(width: 39,height: 39,decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFFCE9BFF), Color(0xFF5A19A8)]),borderRadius: BorderRadius.circular(13)), child: const Center(child: Text('چ',style: TextStyle(fontSize: 27,fontWeight: FontWeight.w900,color: Colors.white)))), const SizedBox(width: 10), const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('چاپار',style: TextStyle(fontWeight: FontWeight.w900)),Text('CHAPAR MESSENGER',style: TextStyle(fontSize: 8,letterSpacing: 1.5,color: purple))])]),
        actions: [IconButton(onPressed: () => widget.onTheme(!widget.light), icon: Icon(widget.light ? Icons.dark_mode : Icons.light_mode,color: purple)), const SizedBox(width: 4)]),
      body: pages[tab],
      bottomNavigationBar: NavigationBar(selectedIndex: tab, onDestinationSelected: (v) => setState(() => tab = v), destinations: const [NavigationDestination(icon: Icon(Icons.chat_bubble_outline),selectedIcon: Icon(Icons.chat_bubble),label: 'گفتگوها'),NavigationDestination(icon: Icon(Icons.circle_outlined),selectedIcon: Icon(Icons.circle),label: 'استاتوس'),NavigationDestination(icon: Icon(Icons.smart_toy_outlined),selectedIcon: Icon(Icons.smart_toy),label: 'بات‌ها'),NavigationDestination(icon: Icon(Icons.person_outline),selectedIcon: Icon(Icons.person),label: 'پروفایل')]),
    );
  }

  Widget _chats() => Column(children: [Container(margin: const EdgeInsets.all(14),padding: const EdgeInsets.all(13),decoration: BoxDecoration(color: purple.withOpacity(.12),borderRadius: BorderRadius.circular(15),border: Border.all(color: purple.withOpacity(.3))),child: const Row(children: [Icon(Icons.lock_outline,color: purple),SizedBox(width: 9),Expanded(child: Text('پیش‌نمایش چاپار • پیام‌ها فعلاً آزمایشی هستند',style: TextStyle(fontSize: 11)))])), Expanded(child: ListView(padding: const EdgeInsets.symmetric(horizontal: 14),children: [ListTile(leading: _avatar('M'),title: const Text('MGH Studios 👑'),subtitle: const Text('به دنیای چاپار خوش آمدید'),trailing: const Text('۲۱:۱۵')),ListTile(leading: _avatar('💜'),title: const Text('دوستان خاص'),subtitle: const Text('عالیه داداش!'),trailing: const Text('۲۰:۵۰')),ListTile(leading: _avatar('🎮'),title: const Text('گروه گیمینگ'),subtitle: const Text('بازی جدید اضافه شد'),trailing: const Text('۱۹:۴۴')),const Divider(),...messages.map((m)=>Align(alignment: Alignment.centerLeft,child: Container(margin: const EdgeInsets.symmetric(vertical: 5),padding: const EdgeInsets.all(12),decoration: BoxDecoration(color: purple.withOpacity(.18),borderRadius: BorderRadius.circular(14)),child: Text(m))))])),Container(padding: const EdgeInsets.fromLTRB(10,8,10,12),child: Row(children: [Expanded(child: TextField(controller: msg,decoration: const InputDecoration(hintText: 'پیامت رو بنویس...',border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(25)))) ,onSubmitted: (_) => _send())),IconButton(onPressed: _send,icon: const Icon(Icons.send,color: purple))]))]);
  void _send(){final t=msg.text.trim();if(t.isNotEmpty)setState(()=>messages.add(t));msg.clear();}
  Widget _statuses() => ListView(padding: const EdgeInsets.all(16),children: [Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,children: [const Text('استاتوس‌ها',style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold)),FilledButton.icon(onPressed: showAddStatus,icon: const Icon(Icons.add),label: const Text('استاتوس جدید'))]),const SizedBox(height: 14),...statuses.map((s)=>Card(child: ListTile(leading: Container(width: 48,height: 48,decoration: BoxDecoration(shape: BoxShape.circle,border: Border.all(color: purple,width: 2)),child: const Icon(Icons.person,color: purple)),title: Text(s.name),subtitle: Text(s.text),trailing: const Text('اکنون',style: TextStyle(fontSize: 10,color: purple))))) ,const SizedBox(height: 12),const Text('در این نسخه نمایشی، استاتوس متنی به‌صورت محلی اضافه می‌شود. انتشار عکس و ویدئو در نسخه متصل به سرور اضافه خواهد شد.',style: TextStyle(fontSize: 12,color: Colors.grey))]);
  Widget _bots() => ListView(padding: const EdgeInsets.all(16),children: [Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,children: [const Text('بات‌های چاپار',style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold)),if(isAdminDemo) FilledButton.icon(onPressed: showCreateBot,icon: const Icon(Icons.add),label: const Text('ساخت بات'))]),const SizedBox(height: 14),...bots.map((b)=>Card(child: ListTile(leading: const CircleAvatar(backgroundColor: Color(0xFF321653),child: Icon(Icons.smart_toy,color: purple)),title: Text(b.name),subtitle: Text(b.description),trailing: const Icon(Icons.chevron_right)))),const SizedBox(height: 12),const Text('ساخت بات در این پیش‌نمایش فقط داخل همین برنامه ذخیره می‌شود. برای استفاده واقعی، پنل مدیر و بات‌ها باید به سرور امن وصل شوند.',style: TextStyle(fontSize: 12,color: Colors.grey))]);
  Widget _profile() => ListView(padding: const EdgeInsets.all(20),children: [Center(child: _avatar('A',size: 82)),const SizedBox(height: 12),const Center(child: Text('Amirali7',style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold))),const Center(child: Text('پروفایل آزمایشی',style: TextStyle(color: Colors.grey))),const SizedBox(height: 25),Card(child: SwitchListTile(value: widget.light,onChanged: widget.onTheme,title: const Text('حالت روشن'),secondary: const Icon(Icons.light_mode,color: purple))),const Card(child: ListTile(leading: Icon(Icons.admin_panel_settings,color: purple),title: Text('پنل مدیریت'),subtitle: Text('نمایش آزمایشی؛ دسترسی واقعی امن هنوز متصل نیست')))]);
  Widget _avatar(String label,{double size=48}) => Container(width:size,height:size,decoration: BoxDecoration(shape: BoxShape.circle,gradient: const LinearGradient(colors: [Color(0xFF9B5CFF),Color(0xFF32104F)])),child: Center(child: Text(label,style: TextStyle(color: Colors.white,fontSize:size*.38,fontWeight: FontWeight.bold))));
}
