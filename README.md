# EV Charger App (Flutter)

This Flutter project is a simple **EV charging‑station finder**.  It lets users sign up, log in and discover nearby electric vehicle charging stations.  A map shows each station’s location and basic details, and the list can be refreshed from Google’s Places API or fall back to an offline JSON file.

## Features

- **Authentication** – Users can sign up and log in with a local credential store (no external authentication provider is used).  Credentials are stored locally using GetStorage.
- **Station discovery** – On launch, the app queries the Google Places API for `electric_vehicle_charging_station` types around a default location (by default, Mumbai).  Results include the station name, address and the number of chargers available.  If the API call fails, the app falls back to a bundled list in `assets/data/stations.json`.
- **Interactive map** – Tapping a station opens a detail page with a map (powered by [flutter_map](https://pub.dev/packages/flutter_map) using OpenStreetMap tiles) showing the charger’s exact location.
- **State management** – [GetX](https://pub.dev/packages/get) is used for routing, dependency injection and reactive state management.
- **Clean architecture** – The code is organized into `data`, `domain` and `presentation` layers for maintainability.

## Getting Started

### Prerequisites

- [Flutter](https://flutter.dev/) SDK ≥ 3.0 installed and added to your `PATH`.
- A Google Cloud project with the **Places API (New)** enabled.  You will need an API key to fetch live charging‑station data.

### Installation

1. **Clone or download** this repository:

   ```bash
   git clone https://github.com/your-username/ev_charger_app.git
   cd ev_charger_app
   ```

2. **Install dependencies**:

   ```bash
   flutter pub get
   ```

3. **Generate platform folders** (if not already present).  This project omits platform folders to keep the repository clean.  Run the following once per clone:

   ```bash
   flutter create .
   ```

4. **Configure your API key** (optional but recommended).  The Google Places API key used in the assignment is currently hard‑coded in `lib/app/data/google_places_service.dart` as `_apiKey`.  In a production application you should store your key securely—e.g. by reading it from environment variables or a secure storage plugin—and avoid committing it to version control.

5. **Run the app** on a device or simulator:

   ```bash
   flutter run -d chrome  # or use android/ios if you have a device or emulator
   ```

### Running Tests

The project includes a basic widget test (`test/widget_test.dart`) that ensures the main app builds without crashing.  To run tests:

```bash
flutter test
```

### Project Structure

- `lib/app/data/google_places_service.dart` – Encapsulates calls to the Google Places API.  It builds a `searchNearby` request with the `electric_vehicle_charging_station` type and parses the response into a simple list of place maps.
- `lib/app/presentation/controllers/station_controller.dart` – Fetches stations from the API, converts them into `Station` objects and provides them to the UI.  If the API request fails, it falls back to the offline JSON file.
- `lib/app/domain/entities/station.dart` – Defines the `Station` model used throughout the app.
- `lib/app/presentation/pages/…` – Contains the UI pages (splash, login, signup, home and detail).  Each page uses GetX for navigation.
- `lib/app/utils/icon_mapper.dart` – Maps amenity strings to Material icons.
- `assets/data/stations.json` – Offline fallback data for EV charging stations.
- `test/widget_test.dart` – A simple widget test that ensures the app builds correctly.

## Security Note

While the API key is included here to demonstrate functionality, **you should not expose your private keys in public repositories**.  Consider using environment variables, encrypted secrets or a proxy backend to keep keys confidential.  See Google’s guidance on [API key restrictions and best practices](https://developers.google.com/maps/api-key-best-practices).

## Contributing

Pull requests are welcome!  Feel free to open an issue if you find bugs or have feature suggestions.
