import 'package:sqflite/sqflite.dart';
import '../../domain/entities/client.dart';
import '../../domain/repositories/client_repository.dart';
import '../local/database_helper.dart';
import '../models/client_model.dart';

class ClientRepositoryImpl implements ClientRepository {
  final DatabaseHelper dbHelper;

  ClientRepositoryImpl(this.dbHelper);

  @override
  Future<List<Client>> getClients() async {
    final db = await dbHelper.database;
    final maps = await db.query('clients');
    return maps.map((map) => ClientModel.fromMap(map)).toList();
  }

  @override
  Future<Client?> getClientById(String id) async {
    final db = await dbHelper.database;
    final maps = await db.query('clients', where: 'id = ?', whereArgs: [id]);

    if (maps.isNotEmpty) {
      return ClientModel.fromMap(maps.first);
    }
    return null;
  }

  @override
  Future<void> saveClient(Client client) async {
    final db = await dbHelper.database;
    final model = ClientModel.fromEntity(client);
    await db.insert(
      'clients',
      model.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<void> deleteClient(String id) async {
    final db = await dbHelper.database;
    await db.delete('clients', where: 'id = ?', whereArgs: [id]);
  }
}
