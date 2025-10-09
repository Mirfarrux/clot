import 'package:clot/features/review/domain/enitities/review_entity.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ReviewModel extends ReviewEntity {
  // ignore: use_super_parameters
  ReviewModel({
    String? id,
    required String productId,
    required String userId,
    required String userName,
    String? userImage,
    required int rating,
    required String comment,
    required DateTime createdAt,
  }) : super(
          id: id,
          productId: productId,
          userId: userId,
          userName: userName,
          userImage: userImage,
          rating: rating,
          comment: comment,
          createdAt: createdAt,
        );

  factory ReviewModel.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    return ReviewModel(
      id: doc.id,
      productId: (data['productId'] ?? '') as String,
      userId: (data['userId'] ?? '') as String,
      userName: (data['userName'] ?? 'Anonim') as String,
      userImage: data['userImage'] as String?,
      rating: (data['rating'] ?? 0) as int,
      comment: (data['comment'] ?? '') as String,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'userId': userId,
      'userName': userName,
      'userImage': userImage,
      'rating': rating,
      'comment': comment,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }
}
