import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/review.dart';
import '../../domain/usecases/get_reviews.dart';
import '../../domain/usecases/add_review.dart';
import 'review_event.dart';
import 'review_state.dart';

class ReviewBloc extends Bloc<ReviewEvent, ReviewState> {
  final GetReviews getReviews;
  final AddReview addReview;

  ReviewBloc(this.getReviews, this.addReview) : super(ReviewInitial()) {
    on<GetReviewsEvent>(_onGetReviews);
    on<AddReviewEvent>(_onAddReview);
  }

  Future<void> _onGetReviews(
      GetReviewsEvent event, Emitter<ReviewState> emit) async {
    emit(ReviewLoading());
    try {
      final reviews = await getReviews(event.productId);
      emit(ReviewLoaded(reviews));
    } catch (e) {
      emit(ReviewError(e.toString()));
    }
  }

  Future<void> _onAddReview(
      AddReviewEvent event, Emitter<ReviewState> emit) async {
    try {
      final review = Review(
        id: "",
        productId: event.productId,
        userId: "demoUser123",
        userName: "Demo User",
        rating: event.rating,
        comment: event.comment,
        createdAt: DateTime.now(),
      );

      await addReview(review);
      final reviews = await getReviews(event.productId);
      emit(ReviewLoaded(reviews));
    } catch (e) {
      emit(ReviewError(e.toString()));
    }
  }
}
