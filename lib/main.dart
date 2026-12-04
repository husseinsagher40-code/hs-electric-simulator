import 'package:flutter/material.dart';

void main() {
  runApp(const HSElectricSimulator());
}

class HSElectricSimulator extends StatelessWidget {
  const HSElectricSimulator({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HS Electric Simulator',
      theme: ThemeData.dark(),
      home: const SimulatorHome(),
    );
  }
}

class SimulatorHome extends StatefulWidget {
  const SimulatorHome({super.key});

  @override
  State<SimulatorHome> createState() => _SimulatorHomeState();
}

class _SimulatorHomeState extends State<SimulatorHome> {
  bool isArabic = true;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection:
          isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: const Color(0xFF10141C),
        appBar: AppBar(
          backgroundColor: const Color(0xFF10141C),
          title: Text(
            isArabic ? 'محاكي التحكم الكهربائي' : 'Electrical Control Simulator',
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  isArabic = !isArabic;
                });
              },
              child: Text(
                isArabic ? 'English' : 'العربية',
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            Container(
              height: 55,
              color: const Color(0xFF1C2432),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _tool('＋', isArabic ? 'إضافة' : 'Add'),
                  _tool('↔', isArabic ? 'توصيل' : 'Wire'),
                  _tool('▶', isArabic ? 'تشغيل' : 'Run'),
                  _tool('■', isArabic ? 'إيقاف' : 'Stop'),
                ],
              ),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF151B25),
                  border: Border.all(color: Colors.blueGrey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    isArabic
                        ? 'مساحة رسم الدوائر الكهربائية'
                        : 'Electrical Circuit Workspace',
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.white70,
                    ),
                  ),
                ),
              ),
            ),
            Container(
              height: 100,
              color: const Color(0xFF1C2432),
              child: Center(
                child: Text(
                  isArabic
                      ? 'مكتبة المكونات الكهربائية'
                      : 'Electrical Components Library',
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tool(String icon, String label) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(icon, style: const TextStyle(fontSize: 20)),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
