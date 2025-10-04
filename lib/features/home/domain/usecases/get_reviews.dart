import '../entities/review.dart';
import '../repos/review_repository.dart';

class GetReviews {
  final ReviewRepository repository;

  GetReviews(this.repository);

  Future<List<Review>> call(String productId) {
    return repository.getReviews(productId);
  }
}
