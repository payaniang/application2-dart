import '../models/user_model.dart';
import 'user_repository.dart';

/// FakeUserRepository : implémentation factice de UserRepository.
///
/// Utile pour :
///  - développer l'interface (View) sans dépendre d'une connexion réseau,
///  - écrire des tests unitaires du ViewModel de façon rapide et fiable,
///  - faire une démonstration hors-ligne.
///
/// Comme elle respecte le même contrat UserRepository que ApiUserRepository,
/// on peut la substituer sans changer une seule ligne du ViewModel.
class FakeUserRepository implements UserRepository {
  /// Petit délai simulé pour reproduire une latence réseau réaliste
  /// (utile pour visualiser l'état de chargement dans la View).
  final Duration simulatedDelay;

  FakeUserRepository({this.simulatedDelay = const Duration(milliseconds: 600)});

  static final List<UserModel> _fakeUsers = [
    const UserModel(
      id: 1,
      fullName: 'Paya',
      username: 'paya',
      email: 'paya@example.sn',
      city: 'Dakar',
    ),
    const UserModel(
      id: 2,
      fullName: 'Mr Arona',
      username: 'arona',
      email: 'arona@example.sn',
      city: 'Thiès',
    ),
    const UserModel(
      id: 3,
      fullName: 'Fatou Sarr',
      username: 'fatou.sarr',
      email: 'fatou.sarr@example.sn',
      city: 'Mbour',
    ),
    const UserModel(
      id: 4,
      fullName: 'Coumba',
      username: 'coumba',
      email: 'coumba@example.sn',
      city: 'Saint-Louis',
    ),
    const UserModel(
      id: 5,
      fullName: 'Aby Diaw',
      username: 'aby.diaw',
      email: 'aby.diaw@example.sn',
      city: 'Kaolack',
    ),
    const UserModel(
      id: 6,
      fullName: 'Seny Mbengue',
      username: 'seny.mbengue',
      email: 'seny.mbengue@example.sn',
      city: 'Ziguinchor',
    ),
  ];

  @override
  Future<List<UserModel>> getUsers() async {
    await Future.delayed(simulatedDelay);
    return List<UserModel>.from(_fakeUsers);
  }
}
