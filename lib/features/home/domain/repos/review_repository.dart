import '../entities/review.dart';

abstract class ReviewRepository {
  Future<List<Review>> getReviews(String productId);
  Future<void> addReview(Review review);
}
