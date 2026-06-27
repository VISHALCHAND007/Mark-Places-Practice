import 'dart:io';

import 'package:favourite_places/models/favourite_place_model.dart';
import 'package:favourite_places/models/location_data.dart';
import 'package:favourite_places/providers/favourites_provider.dart';
import 'package:favourite_places/widgets/image_input.dart';
import 'package:favourite_places/widgets/location_input.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddPlaceScreen extends ConsumerStatefulWidget {
  const AddPlaceScreen({super.key});

  @override
  ConsumerState<AddPlaceScreen> createState() => _AddPlaceScreenState();
}

class _AddPlaceScreenState extends ConsumerState<AddPlaceScreen> {
  final _formKey = GlobalKey<FormState>();
  var _title = '';
  File? _selectedImage;
  CustomLocationData? customLocationData;

  void showToast(String message) {
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    scaffoldMessenger.hideCurrentSnackBar();
    scaffoldMessenger.showSnackBar(
      SnackBar(content: Text(message), showCloseIcon: true),
    );
  }

  void _validate() {
    final isValid = _formKey.currentState?.validate();
    if (_selectedImage == null) {
      showToast('Please click image to proceed.');
    }
    if(customLocationData == null) {
      showToast('Please select your location to proceed.');
    }
    if (isValid != null && isValid && _selectedImage != null && customLocationData != null) {
      _formKey.currentState?.save();
      _saveFavouritePlace();
    }
  }

  void _saveFavouritePlace() {
    //saving the place in provider
    ref
        .read(favouritesProvider.notifier)
        .addFavouritePlace(
      FavouritePlaceModel(
          id: DateTime.now().toString(),
          title: _title,
          image: _selectedImage!,
          location: customLocationData!
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add new place')),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const .all(20),
            child: Column(
              children: [
                TextFormField(
                  decoration: const InputDecoration(label: Text('Title')),
                  validator: (value) {
                    if (value == null || value.isEmpty || value.length < 4) {
                      return 'Enter a valid title.';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _title = value!;
                  },
                ),
                //taking image input
                const SizedBox(height: 10),
                ImageInput(
                  onImageSelected: (selectedImage) =>
                  _selectedImage = selectedImage,
                ),

                //taking image input
                const SizedBox(height: 10),
                LocationInput(onLocationSelected: (locationData) =>
                customLocationData = locationData),

                const SizedBox(height: 10),
                ElevatedButton.icon(
                  onPressed: _validate,
                  label: const Text('Add Place'),
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
