import 'package:favourite_places/helpers/theme/app_theme.dart';
import 'package:favourite_places/models/favourite_place_model.dart';
import 'package:favourite_places/providers/favourites_provider.dart';
import 'package:favourite_places/screens/add_place_screen.dart';
import 'package:favourite_places/screens/place_details_screen.dart';
import 'package:favourite_places/widgets/no_places_found.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() {
    return _HomeScreenState();
  }
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  Future<void>? _placesFuture;

  @override
  void initState() {
    super.initState();
    _placesFuture = ref.read(favouritesProvider.notifier).loadPlaces();
  }

  @override
  Widget build(BuildContext context) {
    final favouritePlaces = ref.watch(favouritesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your places'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddPlaceScreen()),
              );
            },
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: favouritePlaces.isEmpty
          ? const NoPlacesFound()
          : Padding(
              padding: const .all(10),
              child: ListView.builder(
                itemCount: favouritePlaces.length,
                itemBuilder: (ctx, ind) => InkWell(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PlaceDetailsScreen(
                        favouritePlace: favouritePlaces[ind],
                      ),
                    ),
                  ),
                  child: FutureBuilder(
                    future: _placesFuture,
                    builder: (ctx, snapshot) =>
                        snapshot.connectionState == ConnectionState.waiting
                        ? const Center(child: CircularProgressIndicator())
                        : PlaceItem(favouritePlaces: favouritePlaces, ind: ind),
                  ),
                ),
              ),
            ),
    );
  }
}

class PlaceItem extends StatelessWidget {
  const PlaceItem({
    super.key,
    required this.favouritePlaces,
    required this.ind,
  });

  final List<FavouritePlaceModel> favouritePlaces;
  final int ind;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(vertical: 6),
      child: ListTile(
        leading: Hero(
          tag: favouritePlaces[ind].id,
          child: CircleAvatar(
            radius: 26,
            backgroundImage: FileImage(favouritePlaces[ind].image),
          ),
        ),
        title: Text(
          favouritePlaces[ind].title,
          style: theme.textTheme.labelLarge,
        ),
        subtitle: Text(
          'Latitude: ${favouritePlaces[ind].location.latitude}, Longitude: ${favouritePlaces[ind].location.longitude}',
        ),
      ),
    );
  }
}
