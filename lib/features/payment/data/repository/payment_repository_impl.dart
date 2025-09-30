import 'package:clot/features/payment/data/models/payment_card_model.dart';
import 'package:clot/features/payment/domain/entities/payment_entity.dart';
import 'package:clot/features/payment/domain/repository/payment_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class PaymentRepositoryImpl implements PaymentRepository {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  PaymentRepositoryImpl({required this.firestore, required this.auth});

  CollectionReference<Map<String, dynamic>> _cardsRef() {
    final user = auth.currentUser;
    if (user == null) {
      throw Exception("User not authenticated");
    }
    return firestore.collection('users').doc(user.uid).collection('cards');
  }

  @override
  Future<List<PaymentCardModel>> getCards() async {
    final snapshot = await _cardsRef().get();
    return snapshot.docs
        .map((doc) => PaymentCardModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  @override
  Future<void> addCard(PaymentEntity card) async {
    final model = PaymentCardModel(
      id: card.id,
      cardHolder: card.cardHolder,
      cardNumber: card.cardNumber,
      expiry: card.expiry,
      isDefault: card.isDefault,
    );
    await _cardsRef().add(model.toMap());
  }

  @override
  Future<void> removeCard(String id) async {
    await _cardsRef().doc(id).delete();
  }
}
