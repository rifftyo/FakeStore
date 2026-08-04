import 'package:dartz/dartz.dart';
import 'package:fakestore/core/error/failures.dart';
import 'package:fakestore/features/store/domain/entities/product.dart';
import 'package:fakestore/features/store/domain/repositories/store_repository.dart';

class GetProducts {
  final StoreRepository repository;

  const GetProducts(this.repository);

  Future<Either<Failure, List<Product>>> execute() {
    return repository.getProducts();
  }
}