import 'package:dio/dio.dart';
import 'package:fakestore/core/network/dio_client.dart';
import 'package:fakestore/core/network/dio_exception_mapper.dart';
import 'package:fakestore/features/store/data/model/product_response.dart';

abstract class StoreDataSource {
  Future<List<ProductResponse>> getProducts();
  Future<ProductResponse> getProductById(int id);
}

class StoreDataSourceImpl implements StoreDataSource {
  final Dio dio;

  StoreDataSourceImpl(DioClient client) : dio = client.dio;

  @override
  Future<List<ProductResponse>> getProducts() async {
    try {
      final response = await dio.get('/products');
      final List<dynamic> data = response.data;
      return data.map((json) => ProductResponse.fromJson(json)).toList();
    } on DioException catch (e) {
      DioExceptionMapper.map(e);
    }
  }

  @override
  Future<ProductResponse> getProductById(int id) async {
    try {
      final response = await dio.get('/products/$id');
      return ProductResponse.fromJson(response.data);
    } on DioException catch (e) {
      DioExceptionMapper.map(e);
    }
  }
}
