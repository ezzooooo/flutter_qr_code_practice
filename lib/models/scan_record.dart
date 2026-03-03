class ScanRecord {
  final String rawValue;
  final String format;
  final DateTime scannedAt;

  ScanRecord({
    required this.rawValue,
    required this.format,
    required this.scannedAt,
  });

  String get formattedTime {
    final hh = scannedAt.hour.toString().padLeft(2, '0');
    final mm = scannedAt.minute.toString().padLeft(2, '0');
    final ss = scannedAt.second.toString().padLeft(2, '0');
    return '$hh:$mm:$ss';
  }
}
