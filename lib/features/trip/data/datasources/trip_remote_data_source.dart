import '../models/trip_model.dart';

abstract class TripRemoteDataSource {
  Future<TripModel> createTrip(TripModel trip);
  Future<TripModel> updateTrip(TripModel trip);
  Future<List<TripModel>> getTrips();
}
