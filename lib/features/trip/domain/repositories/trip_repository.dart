import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../entities/trip.dart';

abstract class TripRepository {
  Future<Either<Failure, Trip>> startTrip(Trip trip);
  Future<Either<Failure, Trip>> endTrip(Trip trip);
  Future<Either<Failure, List<Trip>>> getTripHistory();
  Future<Either<Failure, Trip>> syncTrip(Trip trip);
}
