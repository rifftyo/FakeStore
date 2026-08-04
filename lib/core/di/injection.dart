import 'package:fakestore/core/network/dio_client.dart';
import 'package:fakestore/core/theme/theme_cubit.dart';
import 'package:fakestore/features/store/injection.dart';
import 'package:get_it/get_it.dart';

final locator = GetIt.instance;

Future<void> initInjection() async {
  // External
  locator.registerLazySingleton(() => DioClient());

  // Theme
  locator.registerLazySingleton<ThemeCubit>(() => ThemeCubit());

  // Features
  initStoreInjection();
}
