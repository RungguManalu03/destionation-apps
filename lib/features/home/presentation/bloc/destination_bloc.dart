import 'package:apps/features/home/data/models/repositories/destination_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'destination_event.dart';
import 'destination_state.dart';

class DestinationBloc extends Bloc<DestinationEvent, DestinationState> {
  final DestinationRepository repository;

  DestinationBloc({required this.repository}) : super(DestinationInitial()) {
    on<LoadDestinations>(_onLoadDestinations);
    on<LoadDestinationById>(_onLoadDestinationById);
    on<RefreshDestinations>(_onRefreshDestinations);
  }

  Future<void> _onLoadDestinations(
    LoadDestinations event,
    Emitter<DestinationState> emit,
  ) async {
    emit(DestinationLoading());

    try {
      final destinations = await repository.getAllDestinations();

      if (destinations.isEmpty) {
        emit(const DestinationError('No destinations found'));
      } else {
        emit(DestinationLoaded(destinations));
      }
    } catch (e) {
      emit(DestinationError('Failed to load destinations: $e'));
    }
  }

  Future<void> _onLoadDestinationById(
    LoadDestinationById event,
    Emitter<DestinationState> emit,
  ) async {
    emit(DestinationDetailLoading());

    try {
      final destination = await repository.getDestinationById(event.id);

      if (destination != null) {
        emit(DestinationDetailLoaded(destination));
      } else {
        emit(const DestinationError('Destination not found'));
      }
    } catch (e) {
      emit(DestinationError('Failed to load destination: $e'));
    }
  }

  Future<void> _onRefreshDestinations(
    RefreshDestinations event,
    Emitter<DestinationState> emit,
  ) async {
    try {
      final destinations = await repository.getAllDestinations();
      emit(DestinationLoaded(destinations));
    } catch (e) {
      emit(DestinationError('Failed to refresh destinations: $e'));
    }
  }
}
