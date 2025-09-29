import 'package:flutter/material.dart';

/// Returns an appropriate icon for a given amenity identifier.
IconData getAmenityIcon(String amenity) {
  switch (amenity) {
    case 'restrooms':
      return Icons.wc;
    case 'cafe':
      return Icons.local_cafe;
    case 'parking':
      return Icons.local_parking;
    case 'wifi':
      return Icons.wifi;
    default:
      return Icons.info;
  }
}