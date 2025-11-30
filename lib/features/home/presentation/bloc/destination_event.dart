import 'package:equatable/equatable.dart';

abstract class DestinationEvent extends Equatable {
  const DestinationEvent();

  @override
  List<Object?> get props => [];
}

class LoadDestinations extends DestinationEvent {}

class LoadDestinationById extends DestinationEvent {
  final int id;

  const LoadDestinationById(this.id);

  @override
  List<Object?> get props => [id];
}

class RefreshDestinations extends DestinationEvent {}
