import 'package:favourite_places/models/favourite_place_model.dart';
import 'package:flutter/material.dart';

class PlaceDetailsScreen extends StatelessWidget {
  const PlaceDetailsScreen({super.key, required this.favouritePlace});

  final FavouritePlaceModel favouritePlace;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Details Screen')),
      body: Stack(
        children: [
          Hero(
            tag: favouritePlace.id,
            child: Image.file(
              favouritePlace.image,
              width: .infinity,
              height: .infinity,
              fit: .cover,
            ),
          ),
        ],
      ),
    );
  }
}
