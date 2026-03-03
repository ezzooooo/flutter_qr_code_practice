import 'package:barcode_widget/barcode_widget.dart';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../utils/input_validator.dart';

class GeneratorPage extends StatefulWidget {
  const GeneratorPage({super.key});

  @override
  State<GeneratorPage> createState() => _GeneratorPageState();
}

class _GeneratorPageState extends State<GeneratorPage> {
  final TextEditingController _controller = TextEditingController();

  String _currentValue = 'HELLO-QR-1234';
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _controller.text = _currentValue;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onInputChanged(String value) {
    final error = InputValidator.validateForCode(value);

    setState(() {
      _errorText = error;
      if (error == null) {
        _currentValue = value.trim();
      }
    });
  }

  void _applySample(String sample) {
    _controller.text = sample;
    _onInputChanged(sample);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'QR/Barcode 생성',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _controller,
              maxLength: InputValidator.maxLength,
              onChanged: _onInputChanged,
              decoration: InputDecoration(
                labelText: '인코딩할 텍스트',
                hintText: '예: https://example.com/ticket/1234',
                border: const OutlineInputBorder(),
                errorText: _errorText,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                OutlinedButton(
                  onPressed: () => _applySample('https://flutter.dev'),
                  child: const Text('샘플 URL'),
                ),
                OutlinedButton(
                  onPressed: () => _applySample('PRODUCT-2026-000123'),
                  child: const Text('샘플 상품코드'),
                ),
              ],
            ),
            const SizedBox(height: 18),
            const Text(
              'QR 코드 (ECC: M)',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Center(
              child: Container(
                padding: const EdgeInsets.all(12),
                color: Colors.white,
                child: QrImageView(
                  data: _currentValue,
                  version: QrVersions.auto,
                  size: 220,
                  backgroundColor: Colors.white,
                  errorCorrectionLevel: QrErrorCorrectLevel.M,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Code128 바코드',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Center(
              child: BarcodeWidget(
                barcode: Barcode.code128(),
                data: _currentValue,
                width: 340,
                height: 90,
                drawText: true,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '현재 값: $_currentValue',
              style: const TextStyle(color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}
