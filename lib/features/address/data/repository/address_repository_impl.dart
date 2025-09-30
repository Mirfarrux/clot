import 'package:clot/features/address/data/models/address_model.dart';
import 'package:clot/features/address/data/source/address_remote_data_source.dart';
import 'package:clot/features/address/domain/entities/address_entity.dart';
import 'package:clot/features/address/domain/repository/address_repository.dart';

class AddressRepositoryImpl implements AddressRepository {
  final AddressRemoteDataSource remoteDataSource;

  AddressRepositoryImpl(this.remoteDataSource);

  @override
  Future<void> addAddress(AddressEntity address) {
    final model = AddressModel(
      id: address.id,
      userId: address.userId,
      title: address.title,
      fullAddress: address.fullAddress,
      lat: address.lat,
      lng: address.lng,
    );
    return remoteDataSource.addAddress(model);
  }

  @override
  Future<List<AddressEntity>> getAddresses(String userId) {
    return remoteDataSource.getAddresses(userId);
  }

  @override
  Future<void> updateAddress(AddressEntity address) {
    final model = AddressModel(
      id: address.id,
      userId: address.userId,
      title: address.title,
      fullAddress: address.fullAddress,
      lat: address.lat,
      lng: address.lng,
    );
    return remoteDataSource.updateAddress(model);
  }

  @override
  Future<void> deleteAddress(String addressId, String userId) {
    return remoteDataSource.deleteAddress(addressId);
  }
}
