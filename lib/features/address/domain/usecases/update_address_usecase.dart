import 'package:clot/features/address/domain/entities/address_entity.dart';
import 'package:clot/features/address/domain/repository/address_repository.dart';

class UpdateAddressUsecase {
  final AddressRepository repository;

  UpdateAddressUsecase(this.repository);

  Future<void> call(AddressEntity address) async {
    return repository.updateAddress(address);
  }
}
