import 'package:clot/features/home/data/models/product_model.dart';
import 'package:clot/features/home/data/sources/product_remote_data_source.dart';

class ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepository({required this.remoteDataSource});

  Future<List<ProductModel>> fetchAllProducts() async {
    return await remoteDataSource.getAllProducts();
  }

  Future<List<ProductModel>> fetchProductsByCategory(String categoryId) async {
    return await remoteDataSource.getProductsByCategory(categoryId);
  }
}
