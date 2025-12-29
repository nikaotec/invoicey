import '../../domain/entities/invoice.dart';

abstract class AiRepository {
  /// Sends raw OCR text to the AI orchestrator (n8n)
  /// and returns a draft invoice.
  Future<Map<String, dynamic>> extractInvoiceData(String rawText);
}
