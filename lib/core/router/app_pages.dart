import 'package:fakestore/core/router/app_routes.dart';
import 'package:fakestore/features/store/injection.dart';
import 'package:fakestore/features/store/presentation/bloc/detail/store_detail_bloc.dart';
import 'package:fakestore/features/store/presentation/bloc/detail/store_detail_event.dart';
import 'package:fakestore/features/store/presentation/bloc/list/store_list_bloc.dart';
import 'package:fakestore/features/store/presentation/bloc/list/store_list_event.dart';
import 'package:fakestore/features/store/presentation/pages/detail_page.dart';
import 'package:fakestore/features/store/presentation/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final Map<String, WidgetBuilder> appPages = {
  AppRoutes.home: (context) {
    return BlocProvider(
      create: (_) => locator<StoreListBloc>()..add(LoadStoreListEvent()),
      child: const HomePage(),
    );
  },
  AppRoutes.storeDetail: (context) {
    final id = ModalRoute.of(context)!.settings.arguments as int;
    return BlocProvider(
      create: (_) => locator<StoreDetailBloc>()..add(LoadStoreDetailEvent(id)),
      child: DetailPage(
        productId: id,
      ),
    );
  },
};
