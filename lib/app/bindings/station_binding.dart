import 'package:get/get.dart';
import '../presentation/controllers/station_controller.dart';

/// Binding that injects the StationController when needed.
class StationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StationController>(() => StationController());
  }
}