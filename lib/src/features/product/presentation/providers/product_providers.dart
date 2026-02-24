import 'package:flutter_assignment/src/core/providers/core_providers.dart';
import 'package:flutter_assignment/src/features/product/data/datasources/product_remote_data_source.dart';
import 'package:flutter_assignment/src/features/product/data/repositories/product_repository_impl.dart';
import 'package:flutter_assignment/src/features/product/domain/entities/product.dart';
import 'package:flutter_assignment/src/features/product/domain/repositories/product_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final productRemoteDataSourceProvider = Provider<ProductRemoteDataSource>(
  (Ref ref) => ProductRemoteDataSource(ref.watch(dioProvider)),
);

final productRepositoryProvider = Provider<ProductRepository>(
  (Ref ref) => ProductRepositoryImpl(ref.watch(productRemoteDataSourceProvider)),
);

final productsProvider = FutureProvider<List<Product>>(
  (Ref ref) => ref.watch(productRepositoryProvider).getProducts(),
);

final productDetailProvider = FutureProvider.family<Product, int>(
  (Ref ref, int id) => ref.watch(productRepositoryProvider).getProductById(id),
);
