import 'package:clot/features/profile/domain/entities/user_entity.dart';
import 'package:clot/features/profile/domain/repository/profile_repository.dart';

class GetUserUsecase {
  final ProfileRepository repository;

  GetUserUsecase(this.repository);

  Future<UserEntity> call(String uid) async {
    return await repository.getProfile(uid);
  }
}
