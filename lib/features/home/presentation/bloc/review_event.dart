abstract class ReviewEvent {}

class GetReviewsEvent extends ReviewEvent {
  final String productId;
  GetReviewsEvent(this.productId);
}

class AddReviewEvent extends ReviewEvent {
  final String productId;
  final int rating;
  final String comment;

  AddReviewEvent(this.productId, this.rating, this.comment);
}
