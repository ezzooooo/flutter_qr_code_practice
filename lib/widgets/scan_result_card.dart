import 'package:flutter/material.dart';

import '../models/scan_record.dart';

class ScanResultCard extends StatelessWidget {
  final ScanRecord record;
  final VoidCallback onCopy;

  const ScanResultCard({super.key, required this.record, required this.onCopy});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: ListTile(
        title: Text(
          record.rawValue,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text('${record.format} • ${record.formattedTime}'),
        trailing: IconButton(
          onPressed: onCopy,
          icon: const Icon(Icons.copy),
          tooltip: '복사',
        ),
      ),
    );
  }
}
