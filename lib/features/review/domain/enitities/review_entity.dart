class ReviewEntity {
  final String? id;
  final String productId;
  final String userId;
  final String userName;
  final String? userImage;
  final int rating;
  final String comment;
  final DateTime createdAt;

  ReviewEntity({
    this.id,
    required this.productId,
    required this.userId,
    required this.userName,
    this.userImage,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });
}
