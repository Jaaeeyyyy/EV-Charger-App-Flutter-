import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../domain/entities/station.dart';
import '../controllers/auth_controller.dart';
import '../controllers/station_controller.dart';
import '../widgets/station_card.dart';
import '../../routes/app_routes.dart';

/// Home page showing a list of available charging stations.
class HomePage extends StatelessWidget {
  HomePage({super.key});

  final StationController stationController = Get.find<StationController>();
  final AuthController authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    // Load stations if not already loaded
    stationController.loadStations();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Charging Stations'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => authController.logout(),
          )
        ],
      ),
      body: Obx(() {
        if (stationController.loading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        final List<Station> stations = stationController.stations;
        return ListView.builder(
          itemCount: stations.length,
          itemBuilder: (context, index) {
            final station = stations[index];
            return StationCard(
              station: station,
              onTap: () => Get.toNamed(AppRoutes.detail, arguments: station),
            );
          },
        );
      }),
    );
  }
}