import '../entities/product.dart';
import '../entities/category.dart';

abstract class HomeRepo {
  Stream<List<Product>> getProducts();
  Stream<List<Category>> getCategories();
}
