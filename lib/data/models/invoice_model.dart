import '../../domain/entities/invoice.dart';
import '../../domain/entities/client.dart';
import '../../domain/entities/invoice_item.dart';
// No data layer imports needed in the model for now

class InvoiceModel extends Invoice {
  InvoiceModel({
    required super.id,
    required super.invoiceNumber,
    required super.date,
    required super.dueDate,
    required super.client,
    required super.items,
    super.status,
    super.currency,
    super.notes,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'number': invoiceNumber,
      'date': date.toIso8601String(),
      'dueDate': dueDate.toIso8601String(),
      'clientId': client.id,
      'status': status.name,
      'currency': currency,
      'notes': notes,
    };
  }

  factory InvoiceModel.fromMap(
    Map<String, dynamic> map,
    Client client,
    List<InvoiceItem> items,
  ) {
    return InvoiceModel(
      id: map['id'],
      invoiceNumber: map['number'],
      date: DateTime.parse(map['date']),
      dueDate: DateTime.parse(map['dueDate']),
      client: client,
      items: items,
      status: InvoiceStatus.values.byName(map['status']),
      currency: map['currency'] ?? 'USD',
      notes: map['notes'],
    );
  }

  factory InvoiceModel.fromEntity(Invoice entity) {
    return InvoiceModel(
      id: entity.id,
      invoiceNumber: entity.invoiceNumber,
      date: entity.date,
      dueDate: entity.dueDate,
      client: entity.client,
      items: entity.items,
      status: entity.status,
      currency: entity.currency,
      notes: entity.notes,
    );
  }
}
