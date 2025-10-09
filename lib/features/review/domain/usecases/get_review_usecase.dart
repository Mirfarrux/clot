import 'package:clot/features/review/domain/enitities/review_entity.dart';
import 'package:clot/features/review/domain/repository/review_repository.dart';

class GetReviewUsecase {
  final ReviewRepository repository;
  GetReviewUsecase(this.repository);

  Stream<List<ReviewEntity>> call(String productId) => repository.getReviews(productId);
}
