import '../models/trip_model.dart';

abstract class TripLocalDataSource {
  Future<void> cacheTrip(TripModel trip);
  Future<TripModel?> getActiveTrip();
  Future<List<TripModel>> getCachedTrips();
}
