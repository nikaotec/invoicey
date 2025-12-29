import '../../domain/entities/invoice.dart';
import '../../domain/entities/client.dart';
import '../../domain/entities/invoice_item.dart';
import '../../domain/repositories/ai_repository.dart';

class CreateInvoiceFromAi {
  final AiRepository aiRepository;

  CreateInvoiceFromAi(this.aiRepository);

  Future<Invoice> execute(String rawText) async {
    final Map<String, dynamic> data = await aiRepository.extractInvoiceData(
      rawText,
    );

    // Mapping logic (Trust but verify)
    final client = Client(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: data['client_name'] ?? 'Unknown Client',
      email: data['client_email'],
    );

    final List<dynamic> itemsData = data['items'] ?? [];
    final items = itemsData
        .map(
          (item) => InvoiceItem(
            id:
                DateTime.now().millisecondsSinceEpoch.toString() +
                item['description'],
            description: item['description'] ?? '',
            quantity: (item['quantity'] ?? 1).toDouble(),
            unitPrice: (item['price'] ?? 0).toDouble(),
          ),
        )
        .toList();

    return Invoice(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      invoiceNumber: data['invoice_number'] ?? 'INV-NEW',
      client: client,
      items: items,
      date: DateTime.now(),
      dueDate: DateTime.now().add(const Duration(days: 7)),
      currency: data['currency'] ?? 'USD',
      notes: data['notes'],
    );
  }
}
