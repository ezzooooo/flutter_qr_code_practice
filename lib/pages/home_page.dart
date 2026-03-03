import 'package:flutter/material.dart';
import 'package:flutter_qr_code_practice/pages/generator_page.dart';
import 'package:flutter_qr_code_practice/pages/scanner_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0;

  final List<Widget> _pages = const [GeneratorPage(), ScannerPage()];

  String _titleByIndex(int index) {
    if (index == 0) return '생성';
    return '스캔';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titleByIndex(_index))),
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (index) {
          setState(() {
            _index = index;
          });
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.qr_code_2), label: '생성'),
          NavigationDestination(icon: Icon(Icons.camera_alt), label: '스캔'),
        ],
      ),
    );
  }
}
