import 'package:fakestore/features/store/domain/usecases/get_product_by_id.dart';
import 'package:fakestore/features/store/presentation/bloc/detail/store_detail_event.dart';
import 'package:fakestore/features/store/presentation/bloc/detail/store_detail_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StoreDetailBloc extends Bloc<StoreDetailEvent, StoreDetailState> {
  final GetProductById getProductById;

  StoreDetailBloc({
    required this.getProductById,
  }) : super(StoreDetailInitial()) {
    on<LoadStoreDetailEvent>(_onLoadStoreDetailEvent);
  }

  Future<void> _onLoadStoreDetailEvent(
    LoadStoreDetailEvent event,
    Emitter<StoreDetailState> emit,
  ) async {
    emit(StoreDetailLoading());

    final result = await getProductById.execute(event.productId);

    result.fold(
      (failure) => emit(StoreDetailError(failure.message)),
      (product) => emit(StoreDetailLoaded(product)),
    );
  }
}