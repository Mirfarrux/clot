import 'package:clot/features/home/domain/entities/product.dart';
import 'package:clot/features/home/domain/repos/product_repository.dart';

class GetProductsByCategory {
  final ProductRepository repository;

  GetProductsByCategory(this.repository);

  Future<List<Product>> call(String categoryId) {
    return repository.getProductsByCategory(categoryId);
  }
}
