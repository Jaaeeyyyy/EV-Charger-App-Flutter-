import 'package:flutter/material.dart';
import '../../domain/entities/station.dart';
import '../../utils/icon_mapper.dart';

/// A card displaying summary information about a charging station.
class StationCard extends StatelessWidget {
  const StationCard({
    super.key,
    required this.station,
    required this.onTap,
  });

  final Station station;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                station.name,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                station.address,
                style: const TextStyle(fontSize: 12),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.bolt, size: 16, color: Colors.green),
                  const SizedBox(width: 4),
                  Text(
                    '${station.availablePoints}/${station.totalPoints} available',
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: station.amenities.map((amenity) {
                  final icon = getAmenityIcon(amenity);
                  final label = amenity.replaceAll('_', ' ');
                  return Chip(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    avatar: Icon(icon, size: 14),
                    label: Text(
                      label,
                      style: const TextStyle(fontSize: 10),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}