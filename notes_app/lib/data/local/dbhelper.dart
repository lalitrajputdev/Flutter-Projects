import 'dart:ffi';
import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  DbHelper._();

  static final DbHelper getInstance = DbHelper._();

  Database? db;

  final String TABLE_NAME = "Notes";
  final String COLUMN_SNO = "sno";
  final String COLUMN_TITLE = "title";
  final String COLUMN_DIS = "disruption";

  Future<Database> getDb() async {
    if (db != null) {
      return db!;
    } else {
      db = await openDb();
      return db!;
    }
  }

  Future<Database> openDb() async {
    Directory directory = await getApplicationDocumentsDirectory();
    String dbPath = join(directory.path, "noteDatabase.db");

    return await openDatabase(
      dbPath,
      onCreate: (db, virsion) {
        db.execute(
          "create table $TABLE_NAME ($COLUMN_SNO INTEGER PRIMARY KEY AUTOINCREMENT ,$COLUMN_TITLE text , $COLUMN_DIS text)",
        );
      },
      version: 1,
    );
  }

  Future<void> addData({required String title, required String dis}) async {
    print("Db Title $title $dis");
    var db = await getDb();

    db.insert(TABLE_NAME, {COLUMN_TITLE: title, COLUMN_DIS: dis});
  }

  Future<List<Map<String, dynamic>>> getAllData() async {
    print("get Data call");
    var db = await getDb();

    List<Map<String, dynamic>> mData = await db.query(TABLE_NAME);
    return mData;
  }

  void updateData({
    required String ntitle,
    required String ndis,
    required int id,
  }) async {
    var db = await getDb();
    db.update(TABLE_NAME, {
      COLUMN_TITLE: ntitle,
      COLUMN_DIS: ndis,
    }, where: "$COLUMN_SNO = $id");
  }

  void deleteData({required int id}) async {
    print("databse prjnt  delete...............");
    var db = await getDb();

    db.delete(TABLE_NAME, where: '$COLUMN_SNO = ?', whereArgs: [id]);
  }
}
