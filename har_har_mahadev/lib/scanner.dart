import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:pro_image_editor/core/models/editor_callbacks/pro_image_editor_callbacks.dart';
import 'package:pro_image_editor/features/main_editor/main_editor.dart';

class scanner extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _QRScannerPageState();
}

class _QRScannerPageState extends State<scanner> {
  String? _qrCodeResult; // To store the scanned QR code
  final ImagePicker _picker = ImagePicker();

  final MobileScannerController _controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.normal,
    facing: CameraFacing.back,
    torchEnabled: false,
  );

  Future<void> _pickAndScanImage() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
    );
    if (pickedFile != null) {
      final String imagePath = pickedFile.path;
      final bool hasQrCode =
          (await _controller.analyzeImage(imagePath)) as bool;
      if (!hasQrCode) {
        setState(() {
          _qrCodeResult = 'No QR code found. Edit the image?';
        });
      }
      Navigator.push(
        context,
        MaterialPageRoute(
          builder:
              (context) => ProImageEditor.file(
                File(imagePath),
                callbacks: ProImageEditorCallbacks(
                  onImageEditingComplete: (bytes) async {
                    print("image click...............");
                    // MobileScannerPlatform.instance.setBarcodeLibraryScriptUrl(imagePath);
                    // Navigator.pop(context); // Return to home screen
                  },
                ),
                // Add your configs here
              ),
        ),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose(); // Clean up the controller
    super.dispose();
  }

  @override
  Widget build(BuildContext context) { 
    return Scaffold(
      appBar: AppBar(
        title: const Text('QR Code Scanner'),
        actions: [
          IconButton(
            icon: const Icon(Icons.flash_on),
            onPressed: () => _controller.toggleTorch(),
            tooltip: 'Toggle Flash',
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            flex: 5,
            child: MobileScanner(
              controller: _controller,
              onDetect: (BarcodeCapture capture) {
                final List<Barcode> barcodes = capture.barcodes;
                if (barcodes.isNotEmpty) {
                  final barcode = barcodes.first;
                  setState(() {
                    _qrCodeResult = barcode.rawValue ?? 'No data found';
                  });
                  _controller.stop();
                  _showResultDialog(context);
                }
              },
            ),
          ),
          Expanded(
            flex: 2,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    _qrCodeResult ?? 'Scan a QR code',
                    style: const TextStyle(fontSize: 18),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _pickAndScanImage,
                  child: const Text('Scan QR from Gallery'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Show a dialog with the scanned result
  void _showResultDialog(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('QR Code Result'),
            content: Text(_qrCodeResult ?? 'No data'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context); // Close dialog
                  _controller.start(); // Restart scanning
                  setState(() {
                    _qrCodeResult = null; // Clear result
                  });
                },
                child: const Text('Scan Again'),
              ),
            ],
          ),
    );
  }
}
