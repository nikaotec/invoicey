import 'client.dart';
import 'invoice_item.dart';

enum InvoiceStatus { draft, sent, paid, overdue }

class Invoice {
  final String id;
  final String invoiceNumber;
  final DateTime date;
  final DateTime dueDate;
  final Client client;
  final List<InvoiceItem> items;
  final InvoiceStatus status;
  final String currency;
  final String? notes;

  Invoice({
    required this.id,
    required this.invoiceNumber,
    required this.date,
    required this.dueDate,
    required this.client,
    required this.items,
    this.status = InvoiceStatus.draft,
    this.currency = 'USD',
    this.notes,
  });

  double get subtotal => items.fold(0, (sum, item) => sum + item.total);
  double get total => subtotal; // Can add tax logic later

  Invoice copyWith({
    String? id,
    String? invoiceNumber,
    DateTime? date,
    DateTime? dueDate,
    Client? client,
    List<InvoiceItem>? items,
    InvoiceStatus? status,
    String? currency,
    String? notes,
  }) {
    return Invoice(
      id: id ?? this.id,
      invoiceNumber: invoiceNumber ?? this.invoiceNumber,
      date: date ?? this.date,
      dueDate: dueDate ?? this.dueDate,
      client: client ?? this.client,
      items: items ?? this.items,
      status: status ?? this.status,
      currency: currency ?? this.currency,
      notes: notes ?? this.notes,
    );
  }
}
