part of 'review_bloc.dart';

abstract class ReviewEvent extends Equatable {
  const ReviewEvent();

  @override
  List<Object?> get props => [];
}

class SubscribeReviewsEvent extends ReviewEvent {
  final String productId;
  const SubscribeReviewsEvent(this.productId);

  @override
  List<Object?> get props => [productId];
}

class UnsubscribeReviewsEvent extends ReviewEvent {}

class ReviewsUpdatedEvent extends ReviewEvent {
  final List<ReviewEntity> reviews;
  const ReviewsUpdatedEvent(this.reviews);

  @override
  List<Object?> get props => [reviews];
}

class ReviewsUpdatedEventError extends ReviewEvent {
  final String message;
  const ReviewsUpdatedEventError(this.message);
  @override
  List<Object?> get props => [message];
}

class AddReviewEvent extends ReviewEvent {
  final String productId;
  final int rating;
  final String comment;
  const AddReviewEvent(this.productId, this.rating, this.comment);

  @override
  List<Object?> get props => [productId, rating, comment];
}
