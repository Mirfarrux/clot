import 'package:clot/features/home/data/sources/review_remote_data_source.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/review.dart';
import '../../domain/repos/review_repository.dart';
import '../models/review_model.dart';

class ReviewRepositoryImpl implements ReviewRepository {
  final ReviewRemoteSource remoteSource;

  ReviewRepositoryImpl(this.remoteSource);

  @override
  Future<List<Review>> getReviews(String productId) async {
    return await remoteSource.getReviews(productId);
  }

  @override
  Future<void> addReview(Review review) async {
    final ref = FirebaseFirestore.instance.collection("reviews").doc();
    final reviewModel = ReviewModel(
      id: ref.id,
      productId: review.productId,
      userId: review.userId,
      userName: review.userName,
      rating: review.rating,
      comment: review.comment,
      createdAt: review.createdAt,
    );
    await remoteSource.addReview(reviewModel);
  }
}
