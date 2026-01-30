import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/trip.dart';

part 'trip_model.g.dart';

@JsonSerializable()
class TripModel extends Trip {
  const TripModel({
    required super.id,
    required super.driverId,
    required super.vehicleId,
    super.startOdometerImage,
    super.endOdometerImage,
    super.startGps,
    super.endGps,
    required super.startTime,
    super.endTime,
    required super.startKm,
    super.endKm,
    super.totalKm,
    required super.status,
  });

  factory TripModel.fromJson(Map<String, dynamic> json) => _$TripModelFromJson(json);
  Map<String, dynamic> toJson() => _$TripModelToJson(this);

  factory TripModel.fromEntity(Trip trip) {
    return TripModel(
      id: trip.id,
      driverId: trip.driverId,
      vehicleId: trip.vehicleId,
      startOdometerImage: trip.startOdometerImage,
      endOdometerImage: trip.endOdometerImage,
      startGps: trip.startGps,
      endGps: trip.endGps,
      startTime: trip.startTime,
      endTime: trip.endTime,
      startKm: trip.startKm,
      endKm: trip.endKm,
      totalKm: trip.totalKm,
      status: trip.status,
    );
  }
}
