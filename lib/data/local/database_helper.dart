import 'dart:async';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('invoicey.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 2,
      onCreate: _createDB,
      onUpgrade: _onUpgrade,
    );
  }

  Future _createDB(Database db, int version) async {
    const idType = 'TEXT PRIMARY KEY';
    const textType = 'TEXT NOT NULL';
    const textNullableType = 'TEXT';
    const doubleType = 'REAL NOT NULL';

    await db.execute('''
CREATE TABLE clients (
  id $idType,
  name $textType,
  email $textNullableType,
  phone $textNullableType,
  address $textNullableType,
  taxId $textNullableType
)
''');

    await db.execute('''
CREATE TABLE invoices (
  id $idType,
  number $textType,
  date $textType,
  dueDate $textType,
  clientId $textType,
  status $textType,
  currency $textType DEFAULT 'USD',
  notes $textNullableType,
  FOREIGN KEY (clientId) REFERENCES clients (id) ON DELETE CASCADE
)
''');

    await db.execute('''
CREATE TABLE invoice_items (
  id $idType,
  invoiceId $textType,
  description $textType,
  quantity $doubleType,
  unitPrice $doubleType,
  FOREIGN KEY (invoiceId) REFERENCES invoices (id) ON DELETE CASCADE
)
''');
  }

  Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute(
        'ALTER TABLE invoices ADD COLUMN currency TEXT DEFAULT "USD"',
      );
    }
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
