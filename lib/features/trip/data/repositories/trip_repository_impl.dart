import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/trip.dart';
import '../../domain/repositories/trip_repository.dart';
import '../datasources/trip_local_data_source.dart';
import '../datasources/trip_remote_data_source.dart';
import '../models/trip_model.dart';
// import '../../../../core/network/network_info.dart'; // Assume network checker exists

class TripRepositoryImpl implements TripRepository {
  final TripRemoteDataSource remoteDataSource;
  final TripLocalDataSource localDataSource;
  // final NetworkInfo networkInfo;

  TripRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    // required this.networkInfo,
  });

  @override
  Future<Either<Failure, Trip>> startTrip(Trip trip) async {
    final tripModel = TripModel.fromEntity(trip);
    try {
      await localDataSource.cacheTrip(tripModel);
      // Try to sync if online
      try {
         // if (await networkInfo.isConnected) 
         await remoteDataSource.createTrip(tripModel);
      } catch (e) {
        // Log sync error, but return success because we saved locally
      }
      return Right(tripModel);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Trip>> endTrip(Trip trip) async {
    final tripModel = TripModel.fromEntity(trip);
    try {
      await localDataSource.cacheTrip(tripModel);
      try {
         await remoteDataSource.updateTrip(tripModel);
      } catch (e) {
         // Log
      }
      return Right(tripModel);
    } catch (e) {
        return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Trip>>> getTripHistory() async {
     try {
       // if online
       // final trips = await remoteDataSource.getTrips();
       // return Right(trips);
       // else
       final trips = await localDataSource.getCachedTrips();
       return Right(trips);
     } catch (e) {
       return Left(CacheFailure(e.toString()));
     }
  }

  @override
  Future<Either<Failure, Trip>> syncTrip(Trip trip) {
    // Implement sync logic
    throw UnimplementedError();
  }
}
