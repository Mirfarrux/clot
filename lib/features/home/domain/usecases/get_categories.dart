import '../entities/category.dart';
import '../repos/home_repo.dart';

class GetCategories {
  final HomeRepo repo;
  GetCategories(this.repo);

  Stream<List<Category>> call() {
    return repo.getCategories();
  }
}
