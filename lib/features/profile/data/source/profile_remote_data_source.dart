import 'package:clot/features/profile/data/models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

abstract class ProfileRemoteDataSource {
  Future<UserModel> getProfile(String uid);
  Future<void> updateProfile(UserModel user);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final FirebaseFirestore firestore;

  ProfileRemoteDataSourceImpl(this.firestore);

  @override
  Future<UserModel> getProfile(String uid) async {
    final doc = await firestore.collection('users').doc(uid).get();
    if (!doc.exists) {
      throw Exception("User not found in Firestore");
    }
    return UserModel.fromMap(doc.data()!..['id'] = doc.id);
  }

  @override
  Future<void> updateProfile(UserModel user) async {
    await firestore.collection('users').doc(user.id).update(user.toMap());
  }
}
