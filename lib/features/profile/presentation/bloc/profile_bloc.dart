import 'package:clot/features/profile/domain/entities/user_entity.dart';
import 'package:clot/features/profile/domain/usecases/get_user_usecase.dart';
import 'package:clot/features/profile/domain/usecases/update_user_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetUserUsecase getUserUsecase;
  final UpdateUserUsecase updateUserUsecase;

  ProfileBloc({required this.getUserUsecase, required this.updateUserUsecase})
    : super(ProfileInitial()) {
    on<LoadProfile>((event, emit) async {
      emit(ProfileLoading());
      try {
        final user = await getUserUsecase(event.uid);
        emit(ProfileLoaded(user: user, isUpdated: false));
      } catch (e) {
        emit(ProfileError(e.toString()));
      }
    });

    on<EditProfile>((event, emit) async {
      emit(ProfileLoading());
      try {
        await updateUserUsecase(event.user);
        final user = await getUserUsecase(event.user.id);
        emit(ProfileLoaded(user: user, isUpdated: true));
      } catch (e) {
        emit(ProfileError(e.toString()));
      }
    });
  }
}
