import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';

class OcrService {
  final TextRecognizer _textRecognizer = TextRecognizer();
  final ImagePicker _imagePicker = ImagePicker();

  Future<String?> recognizeText() async {
    final XFile? image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
    );
    if (image == null) return null;

    final inputImage = InputImage.fromFilePath(image.path);
    final RecognizedText recognizedText = await _textRecognizer.processImage(
      inputImage,
    );

    String text = recognizedText.text;
    return text;
  }

  Future<Map<String, String>> extractClientInfo() async {
    final text = await recognizeText();
    if (text == null) return {};

    // Basic heuristic-based extraction
    // Look for email pattern
    final emailRegex = RegExp(
      r'[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}',
    );
    final emailMatch = emailRegex.firstMatch(text);
    final email = emailMatch?.group(0);

    // Look for name (usually at the top, first few lines)
    final lines = text.split('\n');
    String? name;
    if (lines.isNotEmpty) {
      name = lines.first.trim();
    }

    return {'name': name ?? '', 'email': email ?? ''};
  }

  Future<List<Map<String, dynamic>>> extractItems() async {
    final text = await recognizeText();
    if (text == null) return [];

    final List<Map<String, dynamic>> items = [];
    final lines = text.split('\n');

    for (var line in lines) {
      // Heuristic: look for lines with a price (decimal number)
      final priceRegex = RegExp(r'(\d+[.,]\d{2})');
      final match = priceRegex.firstMatch(line);

      if (match != null) {
        final priceString = match.group(0)!.replaceAll(',', '.');
        final price = double.tryParse(priceString) ?? 0.0;

        // The rest of the line might be the description
        String description = line.replaceFirst(match.group(0)!, '').trim();
        // Clean up common receipt noise
        description = description
            .replaceAll(RegExp(r'[^a-zA-Z0-9 ]'), '')
            .trim();

        if (description.isNotEmpty && price > 0) {
          items.add({
            'description': description,
            'quantity': 1.0,
            'unitPrice': price,
          });
        }
      }
    }

    return items;
  }

  void dispose() {
    _textRecognizer.close();
  }
}
