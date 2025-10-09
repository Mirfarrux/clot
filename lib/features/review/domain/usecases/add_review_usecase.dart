import 'package:clot/features/review/domain/enitities/review_entity.dart';
import 'package:clot/features/review/domain/repository/review_repository.dart';

class AddReviewUsecase {
  final ReviewRepository repository;
  AddReviewUsecase(this.repository);

  Future<void> call(String productId, ReviewEntity review) => repository.addReview(productId, review);
}
