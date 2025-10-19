import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:myapp/app/domain/entities/translation.dart';

class TranslationListItem extends StatelessWidget {
  final Translation translation;

  const TranslationListItem({super.key, required this.translation});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${translation.sourceLanguage} to ${translation.targetLanguage}',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              'Original: ${translation.originalText}',
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 4),
            Text(
              'Translated: ${translation.translatedText}',
              style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 8),
            Text(
              DateFormat.yMMMd().add_jm().format(translation.timestamp.toDate()),
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
