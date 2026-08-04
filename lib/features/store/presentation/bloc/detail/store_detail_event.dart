import 'package:equatable/equatable.dart';

abstract class StoreDetailEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadStoreDetailEvent extends StoreDetailEvent {
  final int productId;

  LoadStoreDetailEvent(this.productId);

  @override
  List<Object?> get props => [productId];
}