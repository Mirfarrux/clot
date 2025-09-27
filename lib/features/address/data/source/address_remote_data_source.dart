import 'package:clot/features/address/data/models/address_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

abstract class AddressRemoteDataSource {
  Future<void> addAddress(AddressModel address);
  Future<List<AddressModel>> getAddresses(String userId);
  Future<void> updateAddress(AddressModel address);
  Future<void> deleteAddress(String id);
}

class AddressRemoteDataSourceImpl implements AddressRemoteDataSource {
  final FirebaseFirestore firestore;

  AddressRemoteDataSourceImpl(this.firestore);

  @override
  Future<void> addAddress(AddressModel address) async {
    final doc = firestore.collection('addresses').doc(address.id);
    await doc.set(address.toJson());
  }

  @override
  Future<List<AddressModel>> getAddresses(String userId) async {
    final querySnapshot = await firestore
        .collection('addresses')
        .where('userId', isEqualTo: userId)
        .get();

    return querySnapshot.docs.map((doc) {
      final data = doc.data();
      return AddressModel.fromJson({
        ...data,
        'id': doc.id,
      });
    }).toList();
  }

  @override
  Future<void> updateAddress(AddressModel address) async {
    final doc = firestore.collection('addresses').doc(address.id);
    await doc.update(address.toJson());
  }

  @override
  Future<void> deleteAddress(String id) async {
    final doc = firestore.collection('addresses').doc(id);
    await doc.delete();
  }
}
