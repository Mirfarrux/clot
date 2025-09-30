import 'package:clot/features/home/domain/entities/product.dart';
import 'package:clot/features/home/domain/repos/product_repository.dart';

class GetProducts {
  final ProductRepository repository;

  GetProducts(this.repository);

  Future<List<Product>> call() => repository.getAllProducts();
}
