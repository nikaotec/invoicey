import 'package:sqflite/sqflite.dart';
import '../../domain/entities/client.dart';
import '../../domain/entities/invoice.dart';
import '../../domain/repositories/invoice_repository.dart';
import '../local/database_helper.dart';
import '../models/invoice_model.dart';
import '../models/client_model.dart';
import '../models/invoice_item_model.dart';

class InvoiceRepositoryImpl implements InvoiceRepository {
  final DatabaseHelper dbHelper;

  InvoiceRepositoryImpl(this.dbHelper);

  @override
  Future<List<Invoice>> getInvoices() async {
    final db = await dbHelper.database;
    final maps = await db.query('invoices');

    List<Invoice> invoices = [];
    for (var map in maps) {
      final invoice = await _hydrateInvoice(map);
      if (invoice != null) {
        invoices.add(invoice);
      }
    }
    return invoices;
  }

  @override
  Future<Invoice?> getInvoiceById(String id) async {
    final db = await dbHelper.database;
    final maps = await db.query('invoices', where: 'id = ?', whereArgs: [id]);

    if (maps.isNotEmpty) {
      return await _hydrateInvoice(maps.first);
    }
    return null;
  }

  Future<Invoice?> _hydrateInvoice(Map<String, dynamic> map) async {
    final db = await dbHelper.database;
    final clientId = map['clientId'];
    final invoiceId = map['id'];

    final clientMaps = await db.query(
      'clients',
      where: 'id = ?',
      whereArgs: [clientId],
    );

    Client client;
    if (clientMaps.isEmpty) {
      // Fallback if client was somehow deleted or missing
      client = Client(id: clientId, name: 'Deleted Client', email: 'N/A');
    } else {
      client = ClientModel.fromMap(clientMaps.first);
    }

    final itemMaps = await db.query(
      'invoice_items',
      where: 'invoiceId = ?',
      whereArgs: [invoiceId],
    );

    final items = itemMaps.map((m) => InvoiceItemModel.fromMap(m)).toList();

    return InvoiceModel.fromMap(map, client, items);
  }

  @override
  Future<void> saveInvoice(Invoice invoice) async {
    final db = await dbHelper.database;

    await db.transaction((txn) async {
      // First, ensure the client exists in the database
      final clientModel = ClientModel.fromEntity(invoice.client);
      await txn.insert(
        'clients',
        clientModel.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

      final model = InvoiceModel.fromEntity(invoice);
      await txn.insert(
        'invoices',
        model.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

      // Simple approach: delete existing items and re-insert
      await txn.delete(
        'invoice_items',
        where: 'invoiceId = ?',
        whereArgs: [invoice.id],
      );

      for (var item in invoice.items) {
        final itemModel = InvoiceItemModel.fromEntity(item);
        await txn.insert('invoice_items', itemModel.toMap(invoice.id));
      }
    });
  }

  @override
  Future<void> deleteInvoice(String id) async {
    final db = await dbHelper.database;
    await db.delete('invoices', where: 'id = ?', whereArgs: [id]);
    // Cascade delete in items handled by SQLite
  }
}
