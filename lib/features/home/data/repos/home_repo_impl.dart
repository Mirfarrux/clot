import '../../domain/entities/product.dart';
import '../../domain/entities/category.dart';
import '../../domain/repos/home_repo.dart';
import '../sources/home_remote_source.dart';

class HomeRepoImpl implements HomeRepo {
  final HomeRemoteSource remote;
  HomeRepoImpl(this.remote);

  @override
  Stream<List<Product>> getProducts() {
    return remote.getProducts();
  }

  @override
  Stream<List<Category>> getCategories() {
    return remote.getCategories();
  }
}
