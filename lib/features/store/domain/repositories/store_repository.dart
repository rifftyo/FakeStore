import 'package:dartz/dartz.dart';
import 'package:fakestore/core/error/failures.dart';
import 'package:fakestore/features/store/domain/entities/product.dart';

abstract class StoreRepository {
  Future<Either<Failure, List<Product>>> getProducts();
  Future<Either<Failure, Product>> getProductById(int id);
}