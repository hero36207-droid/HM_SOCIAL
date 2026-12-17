import 'package:flutter/material.dart';

void main() {
  runApp(const HMApp());
}

class HMApp extends StatelessWidget {
  const HMApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HM SOCIAL',
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int index = 0;
  final screens = [
    Center(child: Text('🏠 الرئيسية\nHM SOCIAL', textAlign: TextAlign.center, style: TextStyle(fontSize: 24))),
    Center(child: Text('🎮 الألعاب\nلودو - دومينو - XO - شطرنج - أونو', textAlign: TextAlign.center, style: TextStyle(fontSize: 20))),
    Center(child: Text('💬 الغرف', style: TextStyle(fontSize: 24))),
    Center(child: Text('👤 حسابي\nهيثم', style: TextStyle(fontSize: 24))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('HM SOCIAL'), backgroundColor: Colors.blue),
      body: screens[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
          BottomNavigationBarItem(icon: Icon(Icons.games), label: 'الألعاب'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'الغرف'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'حسابي'),
        ],
      ),
    );
  }
}
