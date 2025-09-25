import 'package:clot/features/profile/domain/entities/user_entity.dart';
import 'package:clot/features/profile/domain/repository/profile_repository.dart';

class UpdateUserUsecase {
  final ProfileRepository repository;

  UpdateUserUsecase(this.repository);

  Future<void> call(UserEntity user) async {
    await repository.updateProfile(user);
  }
}
