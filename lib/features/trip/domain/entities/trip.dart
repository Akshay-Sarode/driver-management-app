import 'package:equatable/equatable.dart';

enum TripStatus { active, completed }

class Trip extends Equatable {
  final String id;
  final String driverId;
  final String vehicleId;
  final String? startOdometerImage;
  final String? endOdometerImage;
  final String? startGps;
  final String? endGps;
  final DateTime startTime;
  final DateTime? endTime;
  final double startKm;
  final double? endKm;
  final double? totalKm;
  final TripStatus status;

  const Trip({
    required this.id,
    required this.driverId,
    required this.vehicleId,
    this.startOdometerImage,
    this.endOdometerImage,
    this.startGps,
    this.endGps,
    required this.startTime,
    this.endTime,
    required this.startKm,
    this.endKm,
    this.totalKm,
    required this.status,
  });

  @override
  List<Object?> get props => [
        id,
        driverId,
        vehicleId,
        startOdometerImage,
        endOdometerImage,
        startGps,
        endGps,
        startTime,
        endTime,
        startKm,
        endKm,
        totalKm,
        status
      ];
}
