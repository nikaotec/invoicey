import '../../domain/repositories/ai_repository.dart';
import '../ai/n8n_ocr_datasource.dart';

class AiExtractionRepositoryImpl implements AiRepository {
  final N8nOcrDataSource dataSource;

  AiExtractionRepositoryImpl(this.dataSource);

  @override
  Future<Map<String, dynamic>> extractInvoiceData(String rawText) {
    return dataSource.extractInvoiceData(rawText);
  }
}
