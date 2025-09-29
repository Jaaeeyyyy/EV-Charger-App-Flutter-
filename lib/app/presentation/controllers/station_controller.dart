import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:get/get.dart';
import '../../domain/entities/station.dart';
import '../../data/google_places_service.dart';

/// Controller responsible for loading and exposing charging station data.
class StationController extends GetxController {
  /// Reactive list of stations.
  final RxList<Station> stations = <Station>[].obs;

  /// Indicates whether stations are currently being loaded.
  final loading = false.obs;

  /// Loads station data from the bundled JSON file.
  Future<void> loadStations() async {
    if (stations.isNotEmpty) return;
    loading.value = true;
    try {
      // Attempt to fetch live EV charging stations from Google Places API.
      // You can customize the latitude/longitude to the user's current
      // location; here we default to Mumbai (19.0760, 72.8777) for
      // demonstration purposes.
      const double defaultLat = 19.0760;
      const double defaultLng = 72.8777;
      final places = await GooglePlacesService.fetchEVChargingStations(
        latitude: defaultLat,
        longitude: defaultLng,
        radius: 5000,
        maxResults: 20,
      );
      // Convert the Google Places response into Station entities.
      final List<Station> fetched = [];
      int idCounter = 0;
      for (final place in places) {
        final displayName = place['displayName']?['text'] ?? 'Unnamed Station';
        final formattedAddress = place['formattedAddress'] ?? 'Unknown Address';
        final location = place['location'] ?? {};
        final latitude = (location['latitude'] ?? 0).toDouble();
        final longitude = (location['longitude'] ?? 0).toDouble();
        // Derive availablePoints and totalPoints from evChargeOptions if available.
        int available = 0;
        int total = 0;
        final evChargeOptions = place['evChargeOptions'];
        if (evChargeOptions != null) {
          // `connectorCount` provides the total number of connectors.
          final connectorCount = evChargeOptions['connectorCount'];
          if (connectorCount is int) {
            total = connectorCount;
            // For demonstration, assume all connectors are available; live
            // availability is not provided via this API.
            available = connectorCount;
          }
        }
        fetched.add(Station(
          id: idCounter++,
          name: displayName,
          address: formattedAddress,
          latitude: latitude,
          longitude: longitude,
          availablePoints: available,
          totalPoints: total,
          // Amenity data is not available from the API; leave empty.
          amenities: [],
        ));
      }
      stations.value = fetched;
    } catch (e) {
      // On failure (e.g. network error or API quota exceeded) fall back to
      // bundled JSON data so the app still works offline.
      final data = await rootBundle.loadString('assets/data/stations.json');
      final List<dynamic> jsonList = json.decode(data);
      stations.value = jsonList.map((e) => Station.fromJson(e)).toList();
    } finally {
      loading.value = false;
    }
  }
}