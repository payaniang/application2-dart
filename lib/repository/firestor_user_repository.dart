import 'package:app_mvvm_ingc_dfe/models/user_model.dart';
import 'package:app_mvvm_ingc_dfe/repository/user_repository.dart';

class FirestoreUserRepository implements UserRepository {
  @override
  Future<UserModel> deleteUser(int identifiant) {
    // TODO: implement deleteUser
    throw UnimplementedError();
  }

  @override
  Future<List<UserModel>> fetchAllUsers() {
    // TODO: implement fetchAllUsers
    /// Récupération des données depuis firestore
    throw UnimplementedError();
  }

  @override
  Future<UserModel> fetchUser(int identifiant) {
    // TODO: implement fetchUser
    throw UnimplementedError();
  }

  @override
  Future<UserModel> updateUser(UserModel user) {
    // TODO: implement updateUser
    throw UnimplementedError();
  }
}
