import 'package:equatable/equatable.dart';

abstract class StoreListEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadStoreListEvent extends StoreListEvent {}
