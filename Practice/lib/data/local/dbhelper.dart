import 'dart:core';

import 'dart:io';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  // singleton

  DBHelper._();

  static final DBHelper getInstance = DBHelper._();

//   final String TABLE_NAME = "Notes";
//   final String COLUMN_SNO = "s_number";
//   final String COLUMN_TITLE = "title";
//   final String COLUMN_DIS = "disruption";
//
//   Database? db;
//
// // db open (path ->)
//   Future<Database?> getDB() async {
//     if (db != null) {
//       return db!;
//     } else {
//       db = await openDB();
//       return db!;
//     }
//   }

  // Future<Database> openDB() async {
  //   Directory dir = await getApplicationDocumentsDirectory();
  //   String dbPath = join(dir.path, "noteDatabase.db");
  //
  //   return await openDatabase(dbPath, onCreate: (db, virsion) {
  //     db.execute(
  //         "create $TABLE_NAME ($COLUMN_SNO integer primary key autoincrement , $COLUMN_TITLE text ,$COLUMN_DIS text )");
  //   }, version: 1);
  // }

  // void addData({required String mtitle, String mDis}){
  //
  // }

  getAllData(){

  }

  removeData(){

  }

  updateData(){

  }

}
