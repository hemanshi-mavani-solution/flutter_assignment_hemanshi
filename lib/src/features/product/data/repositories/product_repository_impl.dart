import 'package:flutter_assignment/src/features/product/data/datasources/product_remote_data_source.dart';
import 'package:flutter_assignment/src/features/product/domain/entities/product.dart';
import 'package:flutter_assignment/src/features/product/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  const ProductRepositoryImpl(this._remoteDataSource);

  final ProductRemoteDataSource _remoteDataSource;

  @override
  Future<List<Product>> getProducts() => _remoteDataSource.getProducts();

  @override
  Future<Product> getProductById(int id) => _remoteDataSource.getProductById(id);
}
