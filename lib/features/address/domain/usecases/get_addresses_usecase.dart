import 'package:clot/features/address/domain/entities/address_entity.dart';
import 'package:clot/features/address/domain/repository/address_repository.dart';

class GetAddressesUsecase {
  final AddressRepository repository;

  GetAddressesUsecase(this.repository);

  Future<List<AddressEntity>> call(String userId) {
    return repository.getAddresses(userId);
  }
}
