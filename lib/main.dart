import 'package:flutter/material.dart';
import 'package:flutter_qr_code_practice/pages/home_page.dart';

void main() {
  runApp(const QrBarcodePracticeApp());
}

class QrBarcodePracticeApp extends StatelessWidget {
  const QrBarcodePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'QR/Barcode Practice',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
