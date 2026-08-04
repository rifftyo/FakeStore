import 'package:equatable/equatable.dart';
import 'package:fakestore/features/store/domain/entities/product.dart';

abstract class StoreDetailState extends Equatable {
  @override
  List<Object?> get props => [];
}

class StoreDetailInitial extends StoreDetailState {}

class StoreDetailLoading extends StoreDetailState {}

class StoreDetailLoaded extends StoreDetailState {
  final Product product;

  StoreDetailLoaded(this.product);

  @override
  List<Object?> get props => [product];
}

class StoreDetailError extends StoreDetailState {
  final String message;

  StoreDetailError(this.message);

  @override
  List<Object?> get props => [message];
}