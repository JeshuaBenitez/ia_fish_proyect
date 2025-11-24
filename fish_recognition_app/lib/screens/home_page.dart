// lib/screens/home_page.dart
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../models/prediction_result.dart';
import '../services/api_service.dart';
import '../widgets/result_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ImagePicker _picker = ImagePicker();
  XFile? _image;
  PredictionResult? _result;
  bool _loading = false;
  String? _error;

  Future<void> _pickImage() async {
    final img = await _picker.pickImage(source: ImageSource.gallery);
    if (img != null) {
      setState(() {
        _image = img;
        _result = null;
        _error = null;
      });
    }
  }

  Future<void> _predict() async {
    if (_image == null) return;

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final file = File(_image!.path);
      final res = await ApiService.predictFish(file);
      setState(() {
        _result = res;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reconocimiento de Peces'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton.icon(
              icon: const Icon(Icons.photo_library),
              onPressed: _pickImage,
              label: const Text('Seleccionar imagen'),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _image == null
                  ? const Center(
                      child: Text('Selecciona una imagen de un pez'),
                    )
                  : Image.file(File(_image!.path)),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              icon: _loading
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.analytics),
              onPressed: _loading ? null : _predict,
              label: const Text('Clasificar pez'),
            ),
            const SizedBox(height: 8),
            if (_error != null)
              Text(
                _error!,
                style: const TextStyle(color: Colors.red),
              ),
            if (_result != null) ResultCard(result: _result!),
          ],
        ),
      ),
    );
  }
}
