
import 'package:clot/features/review/domain/enitities/review_entity.dart';

abstract class ReviewRepository {
  Stream<List<ReviewEntity>> getReviews(String productId);
  Future<void> addReview(String productId, ReviewEntity review);
}
