import '../models/user_model.dart';

/// UserRepository (abstrait) : contrat que doit respecter toute source
/// de données d'utilisateurs, qu'elle soit réelle (API) ou factice (tests).
///
/// C'est ce contrat que le ViewModel manipule : il ne sait jamais s'il
/// parle à ApiUserRepository ou à FakeUserRepository. Ce découplage est
/// le cœur du pattern MVVM + Repository, et permet de tester le
/// ViewModel sans dépendre du réseau.
abstract class UserRepository {
  Future<List<UserModel>> getUsers();
}
