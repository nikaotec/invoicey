import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../domain/repositories/ai_repository.dart';

class N8nOcrDataSource implements AiRepository {
  // Placeholder URL - This would typically be an environment variable
  // or a constant in a real production environment.
  static const String _webhookUrl =
      'https://n8n.yourserver.com/webhook/invoice-extraction';

  @override
  Future<Map<String, dynamic>> extractInvoiceData(String rawText) async {
    try {
      final response = await http.post(
        Uri.parse(_webhookUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'text': rawText, 'source': 'flutter_app'}),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return data;
      } else {
        throw Exception('Failed to extract data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('n8n connection error: $e');
    }
  }
}
