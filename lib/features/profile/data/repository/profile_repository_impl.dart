import 'package:clot/features/profile/data/models/user_model.dart';
import 'package:clot/features/profile/data/source/profile_remote_data_source.dart';
import 'package:clot/features/profile/domain/entities/user_entity.dart';
import 'package:clot/features/profile/domain/repository/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl(this.remoteDataSource);

  @override
  Future<UserEntity> getProfile(String uid) async {
    return await remoteDataSource.getProfile(uid);
  }

  @override
  Future<void> updateProfile(UserEntity user) async {
    await remoteDataSource.updateProfile(
      UserModel(
        id: user.id,
        name: user.name,
        email: user.email,
        photoUrl: user.photoUrl,
      ),
    );
  }
}
