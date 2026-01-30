import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/trip.dart';
import '../../domain/repositories/trip_repository.dart';
import 'trip_providers.dart';

final tripControllerProvider = StateNotifierProvider<TripController, AsyncValue<void>>((ref) {
  return TripController(ref.watch(tripRepositoryProvider));
});

class TripController extends StateNotifier<AsyncValue<void>> {
  final TripRepository _repository;

  TripController(this._repository) : super(const AsyncData(null));

  Future<void> startTrip(Trip trip) async {
    state = const AsyncLoading();
    final result = await _repository.startTrip(trip);
    result.fold(
      (failure) => state = AsyncError(failure.message, StackTrace.current),
      (success) => state = const AsyncData(null),
    );
  }

  Future<void> endTrip(Trip trip) async {
    state = const AsyncLoading();
    final result = await _repository.endTrip(trip);
    result.fold(
      (failure) => state = AsyncError(failure.message, StackTrace.current),
      (success) => state = const AsyncData(null),
    );
  }
}
