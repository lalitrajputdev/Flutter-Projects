import 'dart:io';

import 'package:flutter/material.dart';
import 'package:har_har_mahadev/RecipesHomePage.dart';
import 'package:har_har_mahadev/scanner.dart';
import 'package:pro_image_editor/pro_image_editor.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mahadev Greetings',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: RecipesHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  File? _image; // Store the picked image
  final picker = ImagePicker();

  // Function to pick an image from the gallery
  Future<void> _pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  // Function to open the ProImageEditor
  void _openEditor(BuildContext context) {
    if (_image != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder:
              (context) => ProImageEditor.file(
                _image!,
                callbacks: ProImageEditorCallbacks(
                  onImageEditingComplete: (bytes) async {
                    setState(() {
                      _image = File.fromRawPath(
                        bytes,
                      ); // Update with edited image
                    });
                    Navigator.pop(context); // Return to home screen
                  },
                ),
              ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Photo Editor')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _image == null
                ? const Text('No image selected.')
                : Image.file(_image!, height: 300),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _pickImage,
              child: const Text('Pick Image'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _image == null ? null : () => _openEditor(context),
              child: const Text('Edit Image'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // print("click scan.......................................");
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => scanner()),
                );
              },
              child: Text("Scanner"),
            ),
          ],
        ),
      ),
    );
  }
}
