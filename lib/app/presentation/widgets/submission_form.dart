import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../providers/translation_provider.dart';

class SubmissionForm extends StatefulWidget {
  const SubmissionForm({super.key});

  @override
  State<SubmissionForm> createState() => _SubmissionFormState();
}

class _SubmissionFormState extends State<SubmissionForm> {
  final _formKey = GlobalKey<FormState>();
  String _sourceLanguage = 'English';
  String _targetLanguage = 'Luganda';
  String _originalText = '';
  String _translatedText = '';

  final List<String> _languages = ['English', 'Luganda', 'Runyankole', 'Acholi', 'Lumasaba'];

  void _trySubmit() {
    final isValid = _formKey.currentState!.validate();
    FocusScope.of(context).unfocus();

    if (isValid) {
      _formKey.currentState!.save();
      final userId = Provider.of<AuthProvider>(context, listen: false).user!.uid;
      Provider.of<TranslationProvider>(context, listen: false).submitTranslation(
        userId,
        _sourceLanguage,
        _targetLanguage,
        _originalText,
        _translatedText,
      );
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Translation submitted successfully!')),
      );
      _formKey.currentState!.reset();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButtonFormField<String>(
            initialValue: _sourceLanguage,
            items: _languages.map((String language) {
              return DropdownMenuItem<String>(
                value: language,
                child: Text(language),
              );
            }).toList(),
            onChanged: (newValue) {
              setState(() {
                _sourceLanguage = newValue!;
              });
            },
            decoration: const InputDecoration(labelText: 'Source Language'),
          ),
          DropdownButtonFormField<String>(
            initialValue: _targetLanguage,
            items: _languages.map((String language) {
              return DropdownMenuItem<String>(
                value: language,
                child: Text(language),
              );
            }).toList(),
            onChanged: (newValue) {
              setState(() {
                _targetLanguage = newValue!;
              });
            },
            decoration: const InputDecoration(labelText: 'Target Language'),
          ),
          TextFormField(
            key: const ValueKey('originalText'),
            validator: (value) {
              if (value!.isEmpty) {
                return 'Please enter the original text.';
              }
              return null;
            },
            onSaved: (value) {
              _originalText = value!;
            },
            decoration: const InputDecoration(labelText: 'Original Text'),
            maxLines: 3,
          ),
          TextFormField(
            key: const ValueKey('translatedText'),
            validator: (value) {
              if (value!.isEmpty) {
                return 'Please enter the translated text.';
              }
              return null;
            },
            onSaved: (value) {
              _translatedText = value!;
            },
            decoration: const InputDecoration(labelText: 'Translated Text'),
            maxLines: 3,
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: _trySubmit,
            child: const Text('Submit Translation'),
          ),
        ],
      ),
    );
  }
}
