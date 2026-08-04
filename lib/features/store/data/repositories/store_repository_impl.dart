import 'package:dartz/dartz.dart';
import 'package:fakestore/core/error/exceptions.dart';
import 'package:fakestore/core/error/failures.dart';
import 'package:fakestore/features/store/data/datasources/store_data_source.dart';
import 'package:fakestore/features/store/domain/entities/product.dart';
import 'package:fakestore/features/store/domain/repositories/store_repository.dart';

class StoreRepositoryImpl implements StoreRepository {
  final StoreDataSource dataSource;

  StoreRepositoryImpl({required this.dataSource});

  @override
  Future<Either<Failure, Product>> getProductById(int id) async {
    try {
      final result = await dataSource.getProductById(id);
      return Right(result.toEntity());
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on UnknownException catch (e) {
      return Left(UnknownFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<Product>>> getProducts() async {
    try {
      final result = await dataSource.getProducts();
      return Right(
        result.map((productResponse) => productResponse.toEntity()).toList(),
      );
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on UnknownException catch (e) {
      return Left(UnknownFailure(e.message));
    }
  }
}
