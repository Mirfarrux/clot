import 'package:clot/features/review/data/models/review_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ReviewRemoteDataSource {
  final FirebaseFirestore firestore;
  ReviewRemoteDataSource(this.firestore);

  Stream<List<ReviewModel>> getReviewsStream(String productId) {
    final coll = firestore
        .collection('products')
        .doc(productId)
        .collection('reviews')
        .orderBy('createdAt', descending: true);
    return coll.snapshots().map((snap) => snap.docs.map((d) => ReviewModel.fromDoc(d)).toList());
  }

  Future<void> addReview(String productId, ReviewModel review) async {
    final coll = firestore.collection('products').doc(productId).collection('reviews');
    final docRef = coll.doc(); 
    final map = review.toMap();
    await docRef.set(map);
  }
}
