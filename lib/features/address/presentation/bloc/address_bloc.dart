import 'package:clot/features/address/domain/entities/address_entity.dart';
import 'package:clot/features/address/domain/usecases/add_address_usecase.dart';
import 'package:clot/features/address/domain/usecases/delete_address_usecase.dart';
import 'package:clot/features/address/domain/usecases/get_addresses_usecase.dart';
import 'package:clot/features/address/domain/usecases/update_address_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'address_event.dart';
part 'address_state.dart';

class AddressBloc extends Bloc<AddressEvent, AddressState> {
  final AddAddressUsecase addAddressUsecase;
  final GetAddressesUsecase getAddressesUsecase;
  final UpdateAddressUsecase updateAddressUsecase;
  final DeleteAddressUsecase deleteAddressUsecase;

  AddressBloc(
    this.addAddressUsecase,
    this.getAddressesUsecase,
    this.updateAddressUsecase,
    this.deleteAddressUsecase,
  ) : super(AddressInitial()) {
    on<LoadAddresses>((event, emit) async {
      emit(AddressLoading());
      try {
        final addresses = await getAddressesUsecase(event.userId);
        emit(AddressLoaded(addresses));
      } catch (e) {
        emit(AddressError(e.toString()));
      }
    });

    on<CreateAddress>((event, emit) async {
      try {
        await addAddressUsecase(event.address);
        add(LoadAddresses(event.address.userId));
      } catch (e) {
        emit(AddressError(e.toString()));
      }
    });

    on<UpdateAddress>((event, emit) async {
      try {
        await updateAddressUsecase(event.address);
        add(LoadAddresses(event.address.userId));
      } catch (e) {
        emit(AddressError(e.toString()));
      }
    });

    on<DeleteAddress>((event, emit) async {
      try {
        await deleteAddressUsecase(event.addressId);
        add(LoadAddresses(event.userId));
      } catch (e) {
        emit(AddressError(e.toString()));
      }
    });
  }
}
