// Local database foundation. Tables will be expanded with migrations
// before the application is used for real school accounting.
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as p;

class FinanceDatabase {
  FinanceDatabase._();
  static final FinanceDatabase instance = FinanceDatabase._();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    final dbPath = await getDatabasesPath();
    _database = await openDatabase(
      p.join(dbPath, 'saint_thomas_finance.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE students (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            surname TEXT NOT NULL,
            postname TEXT NOT NULL,
            firstname TEXT,
            class_name TEXT,
            guardian_name TEXT,
            guardian_phone TEXT,
            whatsapp_consent INTEGER NOT NULL DEFAULT 0,
            created_at TEXT NOT NULL
          )
        ''');
        await db.execute('''
          CREATE TABLE transactions (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            student_id INTEGER,
            transaction_type TEXT NOT NULL,
            amount REAL NOT NULL,
            currency TEXT NOT NULL CHECK(currency IN ('USD', 'CDF')),
            exchange_rate REAL,
            description TEXT,
            transaction_date TEXT NOT NULL,
            created_by TEXT NOT NULL,
            FOREIGN KEY(student_id) REFERENCES students(id)
          )
        ''');
        await db.execute('''
          CREATE TABLE audit_log (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            actor TEXT NOT NULL,
            action TEXT NOT NULL,
            entity_type TEXT NOT NULL,
            entity_id TEXT,
            details TEXT,
            created_at TEXT NOT NULL
          )
        ''');
      },
    );
    return _database!;
  }
}
