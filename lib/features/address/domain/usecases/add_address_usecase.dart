import 'package:clot/features/address/domain/entities/address_entity.dart';
import 'package:clot/features/address/domain/repository/address_repository.dart';

class AddAddressUsecase {
  final AddressRepository repository;

  AddAddressUsecase(this.repository);

  Future<void> call(AddressEntity address) {
    return repository.addAddress(address);
  }
}
