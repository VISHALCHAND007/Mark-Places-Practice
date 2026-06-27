import 'dart:io';

import 'package:favourite_places/models/favourite_place_model.dart';
import 'package:favourite_places/models/location_data.dart';
import 'package:sqflite/sqflite.dart' as sql;
import 'package:sqflite/sqlite_api.dart';
import 'package:path/path.dart' as path;

class DatabaseHelper {
  DatabaseHelper._();

  static const String dbName = 'fav_places';

  static Future<Database> _getDatabase() async {
    final dbPath = await sql.getDatabasesPath();

    return await sql.openDatabase(
      path.join(dbPath, 'places.db'),
      onCreate: (db, version) => db.execute(
        'CREATE TABLE $dbName(id TEXT PRIMARY KEY, title TEXT, image TEXT, lat TEXT, long TEXT)',
      ),
      version: 1,
    );
  }

  static Future<void> insertUser(FavouritePlaceModel favouriteModel) async {
    final db = await _getDatabase();

    await db.insert(dbName, {
      'id': favouriteModel.id,
      'title': favouriteModel.title,
      'image': favouriteModel.image.path,
      'lat': favouriteModel.location.latitude,
      'long': favouriteModel.location.longitude,
    });
  }

  static Future<List<FavouritePlaceModel>> getPlaces() async {
    final db = await _getDatabase();

    final placesData = await db.query(dbName);
    return placesData
        .map(
          (placeRow) => FavouritePlaceModel(
            id: placeRow['id'] as String,
            title: placeRow['title'] as String,
            image: File(placeRow['image'] as String),
            location: CustomLocationData(
              latitude: placeRow['lat'] as String,
              longitude: placeRow['long'] as String,
            ),
          ),
        )
        .toList();
  }
}
