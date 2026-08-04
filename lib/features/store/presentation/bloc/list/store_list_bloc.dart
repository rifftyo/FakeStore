import 'package:fakestore/features/store/domain/usecases/get_products.dart';
import 'package:fakestore/features/store/presentation/bloc/list/store_list_event.dart';
import 'package:fakestore/features/store/presentation/bloc/list/store_list_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StoreListBloc extends Bloc<StoreListEvent, StoreListState> {
  final GetProducts getProducts;

  StoreListBloc({
    required this.getProducts,
  }) : super(StoreListInitial()) {
    on<LoadStoreListEvent>(_onLoadStoreListEvent);
  }

  Future<void> _onLoadStoreListEvent(
    LoadStoreListEvent event,
    Emitter<StoreListState> emit,
  ) async {
    emit(StoreListLoading());

    final result = await getProducts.execute();

    result.fold(
      (failure) => emit(StoreListError(failure.message)),
      (products) => emit(StoreListLoaded(products)),
    );
  }
}