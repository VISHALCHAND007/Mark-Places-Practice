import 'package:favourite_places/helpers/db/database_helper.dart';
import 'package:favourite_places/models/favourite_place_model.dart';
import 'package:flutter_riverpod/legacy.dart';

import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart' as syspath;

class FavouriteNotifier extends StateNotifier<List<FavouritePlaceModel>> {
  FavouriteNotifier() : super(const []);

  void addFavouritePlace(FavouritePlaceModel favouritePlace) async {
    final dataDir = await syspath.getApplicationDocumentsDirectory();
    final filename = path.basename(favouritePlace.image.path);

    final copiedImg = await favouritePlace.image.copy('${dataDir.path}/$filename');
    //replace the image inside the object
    favouritePlace.image = copiedImg;

    //save into the database
    await DatabaseHelper.insertUser(favouritePlace);

    state = [favouritePlace, ...state];
  }
  Future<void> loadPlaces() async {
    final favPlace = await DatabaseHelper.getPlaces();
    state = favPlace;
  }
}

final favouritesProvider = StateNotifierProvider<FavouriteNotifier,
    List<FavouritePlaceModel>>((ref) {
  return FavouriteNotifier();
});