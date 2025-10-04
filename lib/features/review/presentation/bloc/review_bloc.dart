import 'dart:async';

import 'package:clot/features/review/domain/enitities/review_entity.dart';
import 'package:clot/features/review/domain/usecases/add_review_usecase.dart';
import 'package:clot/features/review/domain/usecases/get_review_usecase.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'review_event.dart';
part 'review_state.dart';

class ReviewBloc extends Bloc<ReviewEvent, ReviewState> {
  final GetReviewUsecase getReviews;
  final AddReviewUsecase addReview;
  final FirebaseAuth auth;
  final FirebaseFirestore firestore;

  StreamSubscription<List<ReviewEntity>>? _reviewsSub;

  ReviewBloc({
    required this.getReviews,
    required this.addReview,
    required this.auth,
    required this.firestore,
  }) : super(ReviewInitial()) {
    on<SubscribeReviewsEvent>(_onSubscribe);
    on<UnsubscribeReviewsEvent>(_onUnsubscribe);
    on<ReviewsUpdatedEvent>(_onUpdated);
    on<AddReviewEvent>(_onAddReview);
  }

  Future<void> _onSubscribe(SubscribeReviewsEvent event, Emitter<ReviewState> emit) async {
    emit(ReviewLoading());
    await _reviewsSub?.cancel();
    _reviewsSub = getReviews(event.productId).listen(
      (reviews) => add(ReviewsUpdatedEvent(reviews)),
      onError: (e) => add(ReviewsUpdatedEventError(e.toString())),
    );
  }

  Future<void> _onUnsubscribe(UnsubscribeReviewsEvent event, Emitter<ReviewState> emit) async {
    await _reviewsSub?.cancel();
    _reviewsSub = null;
    emit(ReviewInitial());
  }

  void _onUpdated(ReviewsUpdatedEvent event, Emitter<ReviewState> emit) {
    emit(ReviewLoaded(event.reviews));
  }

  void _onAddReview(AddReviewEvent event, Emitter<ReviewState> emit) async {
    emit(ReviewAdding());
    try {
      final currentUser = auth.currentUser;
      if (currentUser == null) {
        emit(const ReviewError('User not authenticated'));
        return;
      }

      final userDoc = await firestore.collection('users').doc(currentUser.uid).get();
      final userData = userDoc.data();
      final userName = userData?['name'] ?? currentUser.displayName ?? 'User';
      final userImage = userData?['photoUrl'];

      final review = ReviewEntity(
        productId: event.productId,
        userId: currentUser.uid,
        userName: userName,
        userImage: userImage,
        rating: event.rating,
        comment: event.comment,
        createdAt: DateTime.now(),
      );

      await addReview(event.productId, review);

      emit(ReviewAdded());
    } catch (e) {
      emit(ReviewError(e.toString()));
    }
  }

  @override
  Future<void> close() {
    _reviewsSub?.cancel();
    return super.close();
  }
}
