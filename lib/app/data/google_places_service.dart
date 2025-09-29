import 'dart:convert';
import 'package:http/http.dart' as http;

/// Service class to interact with the Google Places API for fetching
/// electric vehicle charging station data. This encapsulates the HTTP
/// request details so other parts of the app do not need to know
/// about request headers or API keys.  The API key is stored as a
/// constant here, but in a production app you should retrieve it
/// securely (for example, from environment variables or a secure
/// secrets manager) rather than checking it into source control.
class GooglePlacesService {
  /// Your Google Maps Places API key.  The key below was provided by the
  /// user; do not reuse it for other projects without permission.  For
  /// security, consider storing this in a secure location and injecting
  /// it at runtime instead of hardcoding it.
  static const String _apiKey = 'AIzaSyCk-phhb0o7mxsEhwsUF3HaTtGo8h5Ma-0';

  /// Fetches a list of nearby electric vehicle charging stations from
  /// Google's Places API.  The [latitude] and [longitude] define the
  /// centre point of the search, and [radius] defines the search
  /// radius in metres.  The API returns up to [maxResults] stations.
  static Future<List<Map<String, dynamic>>> fetchEVChargingStations({
    required double latitude,
    required double longitude,
    int radius = 5000,
    int maxResults = 10,
  }) async {
    final uri = Uri.parse('https://places.googleapis.com/v1/places:searchNearby');
    final body = jsonEncode({
      'includedTypes': ['electric_vehicle_charging_station'],
      'locationRestriction': {
        'circle': {
          'center': {
            'latitude': latitude,
            'longitude': longitude,
          },
          'radius': radius,
        },
      },
      'maxResultCount': maxResults,
    });

    final headers = {
      'Content-Type': 'application/json',
      'X-Goog-Api-Key': _apiKey,
      // Request only the fields we need to reduce payload size and costs.
      'X-Goog-FieldMask':
          'places.displayName,places.formattedAddress,places.location,places.evChargeOptions',
    };
    final response = await http.post(uri, body: body, headers: headers);
    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      final List<dynamic> places = decoded['places'] ?? [];
      return places.cast<Map<String, dynamic>>();
    } else {
      // In case of an error, throw to allow callers to handle fallback logic.
      throw Exception('Failed to fetch stations: ${response.statusCode}');
    }
  }
}