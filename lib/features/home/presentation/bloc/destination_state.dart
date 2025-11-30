import 'package:equatable/equatable.dart';
import '../../data/models/destination_model.dart';

abstract class DestinationState extends Equatable {
  const DestinationState();

  @override
  List<Object?> get props => [];
}

class DestinationInitial extends DestinationState {}

class DestinationLoading extends DestinationState {}

class DestinationLoaded extends DestinationState {
  final List<DestinationModel> destinations;

  const DestinationLoaded(this.destinations);

  @override
  List<Object?> get props => [destinations];
}

class DestinationDetailLoading extends DestinationState {}

class DestinationDetailLoaded extends DestinationState {
  final DestinationModel destination;

  const DestinationDetailLoaded(this.destination);

  @override
  List<Object?> get props => [destination];
}

class DestinationError extends DestinationState {
  final String message;

  const DestinationError(this.message);

  @override
  List<Object?> get props => [message];
}
