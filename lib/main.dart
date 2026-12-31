import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const BinAwadApp());
}

const Color green = Color(0xFF087B55);
const Color gold = Color(0xFFD6A943);

class BinAwadApp extends StatelessWidget {
  const BinAwadApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'وكالة بن عوض',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: green,
        scaffoldBackgroundColor: const Color(0xFFF5F7F5),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> whatsapp(String message) async {
    final uri = Uri.parse(
      'https://wa.me/967780100056?text=${Uri.encodeComponent(message)}',
    );
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: green,
          foregroundColor: Colors.white,
          title: const Text('وكالة بن عوض', style: TextStyle(fontWeight: FontWeight.bold)),
          centerTitle: true,
        ),
        body: ListView(
          children: [
            Container(
              padding: const EdgeInsets.all(25),
              decoration: const BoxDecoration(
                color: green,
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
              ),
              child: Column(
                children: [
                  const Icon(Icons.mosque, color: gold, size: 85),
                  const SizedBox(height: 15),
                  const Text('وكالة بن عوض', style: TextStyle(color: Colors.white, fontSize: 29, fontWeight: FontWeight.bold)),
                  const Text('لخدمات الحج والعمرة والسفريات', style: TextStyle(color: Colors.white, fontSize: 17)),
                  const SizedBox(height: 15),
                  const Text('خدماتنا بسرعة وثقة وأسعار منافسة', style: TextStyle(color: gold, fontSize: 15)),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(18),
              child: Text('خدماتنا', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
            ),
            service(context, Icons.mosque, 'تأشيرة عمرة', 'تقديم طلبات العمرة والاستفسار عنها'),
            service(context, Icons.card_travel, 'تأشيرة زيارة', 'خدمات تأشيرات الزيارة'),
            service(context, Icons.directions_bus, 'حجز تذاكر الباصات', 'من اليمن إلى جميع مدن المملكة'),
            service(context, Icons.flight_takeoff, 'خدمات السفر', 'استفسارات وحجوزات السفر'),
            service(context, Icons.phone_android, 'خدمات الجوال', 'صيانة وبرمجة الهواتف الذكية'),
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
              child: Column(
                children: [
                  const Text('تواصل معنا', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 15),
                  const Icon(Icons.phone_in_talk, color: green, size: 45),
                  const SizedBox(height: 10),
                  const Text('780100056', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
                  const Text('أبين - جيشان', style: TextStyle(fontSize: 17)),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => whatsapp('السلام عليكم، أريد الاستفسار عن خدمات وكالة بن عوض'),
                      icon: const Icon(Icons.chat),
                      label: const Text('تواصل عبر واتساب'),
                      style: ElevatedButton.styleFrom(backgroundColor: green, foregroundColor: Colors.white, padding: const EdgeInsets.all(15)),
                    ),
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(20),
              child: Center(child: Text('جميع الحقوق محفوظة © وكالة بن عوض', style: TextStyle(color: Colors.grey))),
            ),
          ],
        ),
      ),
    );
  }

  Widget service(BuildContext context, IconData icon, String title, String subtitle) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: CircleAvatar(
          backgroundColor: green.withOpacity(0.12),
          radius: 27,
          child: Icon(icon, color: green, size: 28),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 17),
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => RequestPage(title: title)));
        },
      ),
    );
  }
}

class RequestPage extends StatefulWidget {
  final String title;
  const RequestPage({super.key, required this.title});

  @override
  State<RequestPage> createState() => _RequestPageState();
}

class _RequestPageState extends State<RequestPage> {
  final name = TextEditingController();
  final phone = TextEditingController();
  final details = TextEditingController();

  Future<void> send() async {
    if (name.text.trim().isEmpty || phone.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يرجى كتابة الاسم ورقم الهاتف')),
      );
      return;
    }
    final message = 'طلب جديد - وكالة بن عوض\n\nالخدمة: ${widget.title}\nالاسم: ${name.text}\nرقم الهاتف: ${phone.text}\nالتفاصيل: ${details.text}';
    final uri = Uri.parse(
      'https://wa.me/967780100056?text=${Uri.encodeComponent(message)}',
    );
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  void dispose() {
    name.dispose();
    phone.dispose();
    details.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(backgroundColor: green, foregroundColor: Colors.white, title: Text(widget.title)),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text('طلب ${widget.title}', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            TextField(
              controller: name,
              decoration: const InputDecoration(labelText: 'الاسم الكامل', border: OutlineInputBorder(), prefixIcon: Icon(Icons.person)),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: phone,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'رقم الهاتف', border: OutlineInputBorder(), prefixIcon: Icon(Icons.phone)),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: details,
              maxLines: 4,
              decoration: const InputDecoration(labelText: 'تفاصيل الطلب', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 25),
            SizedBox(
              height: 55,
              child: ElevatedButton.icon(
                onPressed: send,
                icon: const Icon(Icons.send),
                label: const Text('إرسال الطلب'),
                style: ElevatedButton.styleFrom(backgroundColor: green, foregroundColor: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
