import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/review_model.dart';

class ReviewRemoteSource {
  final FirebaseFirestore firestore;

  ReviewRemoteSource(this.firestore);

  Future<List<ReviewModel>> getReviews(String productId) async {
    final snapshot = await firestore
        .collection("reviews")
        .where("productId", isEqualTo: productId)
        .orderBy("createdAt", descending: true)
        .get();

    return snapshot.docs.map((doc) => ReviewModel.fromMap(doc.data())).toList();
  }

  Future<void> addReview(ReviewModel review) async {
    await firestore.collection("reviews").doc(review.id).set(review.toMap());
  }
}
