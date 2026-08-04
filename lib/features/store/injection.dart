import 'package:fakestore/features/store/data/datasources/store_data_source.dart';
import 'package:fakestore/features/store/data/repositories/store_repository_impl.dart';
import 'package:fakestore/features/store/domain/repositories/store_repository.dart';
import 'package:fakestore/features/store/domain/usecases/get_product_by_id.dart';
import 'package:fakestore/features/store/domain/usecases/get_products.dart';
import 'package:fakestore/features/store/presentation/bloc/detail/store_detail_bloc.dart';
import 'package:fakestore/features/store/presentation/bloc/list/store_list_bloc.dart';
import 'package:get_it/get_it.dart';

final locator = GetIt.instance;

void initStoreInjection() {
  // Data Sources
  locator.registerLazySingleton<StoreDataSource>(
    () => StoreDataSourceImpl(locator()),
  );

  // Repositories
  locator.registerLazySingleton<StoreRepository>(
    () => StoreRepositoryImpl(dataSource: locator<StoreDataSource>()),
  );

  // Use Cases
  locator.registerLazySingleton(() => GetProducts(locator()));
  locator.registerLazySingleton(() => GetProductById(locator()));

  // Bloc
  locator.registerFactory(
    () => StoreListBloc(getProducts: locator()),
  );

  locator.registerFactory(
    () => StoreDetailBloc(getProductById: locator()),
  );
}
