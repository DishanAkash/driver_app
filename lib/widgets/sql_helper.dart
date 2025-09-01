import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart' as sql;

class SQLHelper {
  static Future<void> createTables(sql.Database database) async {
    await database.execute("""CREATE TABLE offline(
        id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
        shipment_no TEXT,
        loc_name TEXT,    
        loc_InTime TIMESTAMP ,
        loc_OutTime TIMESTAMP,
        loc_id TEXT,
        picture TEXT,
        signature TEXT,
        status TEXT,
        l_status TEXT    
      )
      """);
  }

  static Future<sql.Database> db() async {
    return sql.openDatabase(
      'dbtech.db',
      version: 1,
      onCreate: (sql.Database database, int version) async {
        await createTables(database);
      },
    );
  }

  // Create new item (journal)
  static Future<int> createItem(
      String shipment_no, String? loc_name, String loc_id) async {
    final db = await SQLHelper.db();

    final data = {
      'loc_name': loc_name,
      'shipment_no': shipment_no,
      'loc_id': loc_id,
      'loc_InTime': '',
      'loc_OutTime': '',
      'picture': '',
      'signature': '',
      'status':'0',
      'l_status':''
    };
    final id = await db.insert('offline', data,
        conflictAlgorithm: sql.ConflictAlgorithm.replace);
    return id;
  }

  // Read all items (journals)
  static Future<List<Map<String, dynamic>>> getItems() async {
    final db = await SQLHelper.db();
    return db.query('offline', orderBy: "id");
  }

  // Read a single item by id
  // The app doesn't use this method but I put here in case you want to see it
  static Future<List<Map<String, dynamic>>> getItem(int id) async {
    final db = await SQLHelper.db();
    return db.query('offline', where: "id = ?", whereArgs: [id], limit: 1);
  }

  // Update an item by id
  static Future<int> updateLocationInTime(String id) async {
    final db = await SQLHelper.db();

    final data = {'loc_InTime': DateTime.now().toString()};

    final result =
        await db.update('offline', data, where: "loc_id = ?", whereArgs: [id]);
    return result;
  }

  static Future<int> updateLocationOutTime(String id) async {
    final db = await SQLHelper.db();

    final data = {'loc_OutTime': DateTime.now().toString()};

    final result =
        await db.update('offline', data, where: "loc_id = ?", whereArgs: [id]);
    return result;
  }

  static Future<int> updatePicture(String id, String picture) async {
    final db = await SQLHelper.db();

    final data = {'picture': picture};

    final result =
        await db.update('offline', data, where: "loc_id = ?", whereArgs: [id]);
    return result;
  }

  static Future<int> updateSignature(String id, String signature) async {
    final db = await SQLHelper.db();

    final data = {'signature': signature};

    final result =
        await db.update('offline', data, where: "loc_id = ?", whereArgs: [id]);
    return result;
  }
  // update status...............................
  static Future<int> updateStatus(String id) async {
    final db = await SQLHelper.db();

    final data = {'status': '1'};

    final result =
    await db.update('offline', data, where: "loc_id = ?", whereArgs: [id]);
    return result;
  }
  static Future<int> updateLocationStatus(String id) async {
    final db = await SQLHelper.db();

    final data = {'l_status': 'Visited'};

    final result =
    await db.update('offline', data, where: "loc_id = ?", whereArgs: [id]);
    return result;
  }

  // Delete
  static Future<void> deleteItem(String id) async {
    final db = await SQLHelper.db();
    try {
      await db.delete("offline", where: "loc_id = ?", whereArgs: [id]);
    } catch (err) {
      debugPrint("Something went wrong when deleting an item: $err");
    }
  }
  static Future<void> deleteItems(String shipmentNo) async {
    final db = await SQLHelper.db();
    try {
      await db.delete("offline", where: "shipment_no = ?", whereArgs: [shipmentNo]);
    } catch (err) {
      debugPrint("Something went wrong when deleting an item: $err");
    }
  }
}
