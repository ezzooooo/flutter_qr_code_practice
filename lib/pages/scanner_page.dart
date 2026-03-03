import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../models/scan_record.dart';
import '../widgets/scan_result_card.dart';

class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key});

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  final MobileScannerController _controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.normal,
    facing: CameraFacing.back,
    torchEnabled: false,
  );

  final List<ScanRecord> _records = [];

  String? _lastRawValue;
  DateTime? _lastDetectedAt;
  bool _isTorchOn = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _formatName(BarcodeType? type) {
    if (type == null) return 'unknown';
    return type.name;
  }

  void _onDetect(BarcodeCapture capture) {
    String? detectedValue;
    BarcodeType? detectedType;

    for (final barcode in capture.barcodes) {
      final value = barcode.rawValue?.trim();
      if (value != null && value.isNotEmpty) {
        detectedValue = value;
        detectedType = barcode.type;
        break;
      }
    }

    if (detectedValue == null) return;

    final now = DateTime.now();
    final isDuplicateInShortWindow =
        _lastRawValue == detectedValue &&
        _lastDetectedAt != null &&
        now.difference(_lastDetectedAt!) < const Duration(seconds: 2);

    if (isDuplicateInShortWindow) {
      return;
    }

    _lastRawValue = detectedValue;
    _lastDetectedAt = now;

    setState(() {
      _records.insert(
        0,
        ScanRecord(
          rawValue: detectedValue!,
          format: _formatName(detectedType),
          scannedAt: now,
        ),
      );
      if (_records.length > 10) {
        _records.removeLast();
      }
    });
  }

  Future<void> _toggleTorch() async {
    await _controller.toggleTorch();
    if (!mounted) return;
    setState(() {
      _isTorchOn = !_isTorchOn;
    });
  }

  Future<void> _copyText(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('클립보드에 복사했습니다.')));
  }

  @override
  Widget build(BuildContext context) {
    final latest = _records.isNotEmpty ? _records.first : null;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _toggleTorch,
                    icon: Icon(_isTorchOn ? Icons.flash_on : Icons.flash_off),
                    label: Text(_isTorchOn ? '플래시 ON' : '플래시 OFF'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _controller.switchCamera,
                    icon: const Icon(Icons.cameraswitch),
                    label: const Text('카메라 전환'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            AspectRatio(
              aspectRatio: 1,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: MobileScanner(
                  controller: _controller,
                  onDetect: _onDetect,
                ),
              ),
            ),
            const SizedBox(height: 12),
            if (latest != null)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.blueGrey.shade50,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '최근 인식: ${latest.rawValue}',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Text(
                  '스캔 히스토리 (최대 10개)',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    setState(_records.clear);
                  },
                  child: const Text('초기화'),
                ),
              ],
            ),
            Expanded(
              child: _records.isEmpty
                  ? const Center(child: Text('아직 스캔 결과가 없습니다.'))
                  : ListView.builder(
                      itemCount: _records.length,
                      itemBuilder: (context, index) {
                        final record = _records[index];
                        return ScanResultCard(
                          record: record,
                          onCopy: () => _copyText(record.rawValue),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
