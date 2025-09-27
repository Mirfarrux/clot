import 'package:clot/features/address/domain/repository/address_repository.dart';

class DeleteAddressUsecase {
  final AddressRepository repository;

  DeleteAddressUsecase(this.repository);

  Future<void> call(String id) async {
    return await repository.deleteAddress(id, id);
  }
}
