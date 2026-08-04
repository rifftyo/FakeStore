import 'package:equatable/equatable.dart';
import 'package:fakestore/features/store/domain/entities/product.dart';

abstract class StoreListState extends Equatable {
  @override
  List<Object?> get props => [];
}

class StoreListInitial extends StoreListState {}

class StoreListLoading extends StoreListState {}

class StoreListLoaded extends StoreListState {
  final List<Product> products;

  StoreListLoaded(this.products);

  @override
  List<Object?> get props => [products];
}

class StoreListError extends StoreListState {
  final String message;

  StoreListError(this.message);

  @override
  List<Object?> get props => [message];
}