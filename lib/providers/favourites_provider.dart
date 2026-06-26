import 'package:favourite_places/models/favourite_place_model.dart';
import 'package:flutter_riverpod/legacy.dart';

class FavouriteNotifier extends StateNotifier<List<FavouritePlaceModel>> {
  FavouriteNotifier() : super(const []);

  void addFavouritePlace(FavouritePlaceModel favouritePlace) {
    state = [favouritePlace, ...state];
  }
}

final favouritesProvider = StateNotifierProvider<FavouriteNotifier,
    List<FavouritePlaceModel>>((ref) {
  return FavouriteNotifier();
});