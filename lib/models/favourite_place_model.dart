import 'dart:io';

import 'package:favourite_places/models/location_data.dart';

class FavouritePlaceModel {
  FavouritePlaceModel({
    required this.id,
    required this.title,
    required this.image,
    required this.location,
  });

  final String id;
  final String title;
  File image;
  final CustomLocationData location;
}
