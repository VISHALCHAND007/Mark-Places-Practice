import 'package:flutter/material.dart';
import 'package:location/location.dart';
import 'package:favourite_places/models/location_data.dart';

class LocationInput extends StatefulWidget {
  const LocationInput({super.key, required this.onLocationSelected});

  final void Function(CustomLocationData location) onLocationSelected;

  @override
  State<StatefulWidget> createState() {
    return _LocationInputState();
  }
}

class _LocationInputState extends State<LocationInput> {
  String? _userLocation;
  var _isLoading = false;

  void _getCurrentLocation() async {
    final location = Location();

    bool serviceEnabled;
    PermissionStatus permissionGranted;

    serviceEnabled = await location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await location.requestService();
      if (!serviceEnabled) return;
    }

    permissionGranted = await location.hasPermission();

    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await location.requestPermission();
      if (permissionGranted != PermissionStatus.granted) return;
    }
    setState(() {
      _isLoading = true;
    });
    final locationData = await location.getLocation();
    setState(() {
      _isLoading = false;
      _userLocation = '${locationData.latitude}, ${locationData.longitude}';
    });

    widget.onLocationSelected(
      CustomLocationData(
        latitude: locationData.latitude.toString(),
        longitude: locationData.longitude.toString(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget previewContent = Text(
      _userLocation == null ? 'No location chosen!' : _userLocation!,
      style: Theme.of(context).textTheme.bodyLarge,
    );

    if (_isLoading) {
      previewContent = const CircularProgressIndicator();
    }

    return Column(
      children: [
        Container(
          height: 160,
          width: .infinity,
          alignment: .center,
          decoration: BoxDecoration(
            borderRadius: .circular(12),
            border: .all(
              width: 1,
              color: Theme.of(context).colorScheme.primary.withAlpha(50),
            ),
          ),
          child: previewContent,
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: .spaceEvenly,
          children: [
            TextButton.icon(
              onPressed: _getCurrentLocation,
              label: const Text('Get Current Location'),
              icon: const Icon(Icons.location_on),
            ),
            TextButton.icon(
              onPressed: () {},
              label: const Text('Select On Map'),
              icon: const Icon(Icons.map),
            ),
          ],
        ),
      ],
    );
  }
}
