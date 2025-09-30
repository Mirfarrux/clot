
import 'package:clot/features/home/data/sources/product_remote_data_source.dart';
import 'package:clot/features/home/domain/entities/product.dart';
import 'package:clot/features/home/domain/repos/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remote;

  ProductRepositoryImpl(this.remote);

  @override
  Future<List<Product>> getAllProducts() => remote.getAllProducts();

  @override
  Future<List<Product>> getProductsByCategory(String categoryId) =>
      remote.getProductsByCategory(categoryId);
}
