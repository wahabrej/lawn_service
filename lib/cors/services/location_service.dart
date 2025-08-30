import 'dart:async';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationService {
  final StreamController<String> _locationStreamController =
  StreamController<String>.broadcast();

  Stream<String> get locationStream => _locationStreamController.stream;

  LocationService() {
    _init();
  }

  Future<void> _init() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _locationStreamController.add("Location services disabled");
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        _locationStreamController.add("Location permission denied");
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      _locationStreamController.add("Location permission permanently denied");
      return;
    }

    Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.best,
        distanceFilter: 10,
      ),
    ).listen((Position position) {
      _resolveAddress(position.latitude, position.longitude);
    });
  }

  Future<void> _resolveAddress(double lat, double lng) async {
    try {
      final placemarks = await placemarkFromCoordinates(lat, lng);
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        final address = [
          place.name,
          place.subThoroughfare,
          place.thoroughfare,
          place.subLocality,
          place.locality,
          place.administrativeArea,
          place.country
        ].where((component) => component != null && component.isNotEmpty).join(', ');
        _locationStreamController.add(address);
      } else {
        _locationStreamController.add("Unknown Location");
      }
    } catch (e) {
      _locationStreamController.add("Error: $e");
    }
  }


  void dispose() {
    _locationStreamController.close();
  }
}
