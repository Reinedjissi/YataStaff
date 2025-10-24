import 'package:equatable/equatable.dart';

abstract class AcceuilEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadAcceuilData extends AcceuilEvent {}
