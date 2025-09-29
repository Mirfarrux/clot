part of 'address_bloc.dart';

abstract class AddressEvent {}

class LoadAddresses extends AddressEvent {
  final String userId;
  LoadAddresses(this.userId);
}

class CreateAddress extends AddressEvent {
  final AddressEntity address;
  CreateAddress(this.address);
}

class UpdateAddress extends AddressEvent {
  final AddressEntity address;
  UpdateAddress(this.address);
}

class DeleteAddress extends AddressEvent {
  final String addressId;
  final String userId; 

  DeleteAddress(this.addressId, this.userId);
}
