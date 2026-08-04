import 'package:dartz/dartz.dart';
import 'package:fakestore/core/error/failures.dart';
import 'package:fakestore/features/store/domain/entities/product.dart';
import 'package:fakestore/features/store/domain/repositories/store_repository.dart';

class GetProductById {
  final StoreRepository repository;

  const GetProductById(this.repository);

  Future<Either<Failure, Product>> execute(int id) {
    return repository.getProductById(id);
  }
}