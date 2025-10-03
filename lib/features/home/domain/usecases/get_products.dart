import '../entities/product.dart';
import '../repos/home_repo.dart';

class GetProducts {
  final HomeRepo repo;
  GetProducts(this.repo);

  Stream<List<Product>> call() {
    return repo.getProducts();
  }
}
