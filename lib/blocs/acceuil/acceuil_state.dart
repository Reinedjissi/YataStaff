import 'package:equatable/equatable.dart';

abstract class AcceuilState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AcceuilInitial extends AcceuilState {}

class AcceuilLoading extends AcceuilState {}

class AcceuilLoaded extends AcceuilState {
  final String message;

  AcceuilLoaded(this.message);

  @override
  List<Object?> get props => [message];
}

class AcceuilError extends AcceuilState {
  final String error;

  AcceuilError(this.error);

  @override
  List<Object?> get props => [error];
}