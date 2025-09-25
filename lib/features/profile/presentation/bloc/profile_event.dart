part of 'profile_bloc.dart';

abstract class ProfileEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadProfile extends ProfileEvent {
  final String uid;
  LoadProfile(this.uid);
}

class EditProfile extends ProfileEvent {
  final UserEntity user;
  EditProfile(this.user);
}
