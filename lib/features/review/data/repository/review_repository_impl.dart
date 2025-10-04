
import 'package:clot/features/review/data/models/review_model.dart';
import 'package:clot/features/review/data/source/review_remote_data_source.dart';
import 'package:clot/features/review/domain/enitities/review_entity.dart';
import 'package:clot/features/review/domain/repository/review_repository.dart';

class ReviewRepositoryImpl implements ReviewRepository {
  final ReviewRemoteDataSource remote;

  ReviewRepositoryImpl(this.remote);

  @override
  Stream<List<ReviewEntity>> getReviews(String productId) {
    return remote.getReviewsStream(productId).map((models) => models.map((m) => ReviewEntity(
          id: m.id,
          productId: m.productId,
          userId: m.userId,
          userName: m.userName,
          userImage: m.userImage,
          rating: m.rating,
          comment: m.comment,
          createdAt: m.createdAt,
        )).toList());
  }

  @override
  Future<void> addReview(String productId, ReviewEntity review) async {
    final model = ReviewModel(
      productId: review.productId,
      userId: review.userId,
      userName: review.userName,
      userImage: review.userImage,
      rating: review.rating,
      comment: review.comment,
      createdAt: review.createdAt,
    );
    await remote.addReview(productId, model);
  }
}
