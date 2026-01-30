import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/trip_local_data_source.dart';
import '../../data/datasources/trip_remote_data_source.dart';
import '../../data/repositories/trip_repository_impl.dart';
import '../../domain/repositories/trip_repository.dart';
// import 'package:hive/hive.dart'; // Import Hive

// Pseudo-mocks for data sources for now as we didn't implement the full classes (impl files)
// Ideally we create TripLocalDataSourceImpl and TripRemoteDataSourceImpl
class TripLocalDataSourceImpl implements TripLocalDataSource {
  @override
  Future<void> cacheTrip(trip) async {}
  @override
  Future<List> getCachedTrips() async => [];
  @override
  Future getActiveTrip() async => null;
}

class TripRemoteDataSourceImpl implements TripRemoteDataSource {
  @override
  Future createTrip(trip) async => trip;
  @override
  Future updateTrip(trip) async => trip;
  @override
  Future<List> getTrips() async => [];
}

final tripLocalDataSourceProvider = Provider<TripLocalDataSource>((ref) {
  return TripLocalDataSourceImpl();
});

final tripRemoteDataSourceProvider = Provider<TripRemoteDataSource>((ref) {
  return TripRemoteDataSourceImpl();
});

final tripRepositoryProvider = Provider<TripRepository>((ref) {
  return TripRepositoryImpl(
    localDataSource: ref.watch(tripLocalDataSourceProvider),
    remoteDataSource: ref.watch(tripRemoteDataSourceProvider),
  );
});
