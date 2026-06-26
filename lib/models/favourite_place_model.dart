import 'dart:io';

class FavouritePlaceModel {
  const FavouritePlaceModel({
    required this.id,
    required this.title,
    required this.image,
  });

  final String id;
  final String title;
  final File image;
}
