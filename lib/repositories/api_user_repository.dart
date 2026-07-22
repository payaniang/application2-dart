import '../models/user_model.dart';
import '../services/http_user_service.dart';
import 'user_repository.dart';

/// ApiUserRepository : implémentation concrète de UserRepository qui va
/// chercher les données via le HttpUserService (donc via le réseau réel).
///
/// C'est la seule classe qui fait le lien entre le monde "DTO / HTTP"
/// et le monde "Model" utilisé par le ViewModel.
class ApiUserRepository implements UserRepository {
  final HttpUserService _httpService;

  ApiUserRepository({HttpUserService? httpService})
      : _httpService = httpService ?? HttpUserService();

  @override
  Future<List<UserModel>> getUsers() async {
    final dtos = await _httpService.fetchUsers();
    return dtos.map((dto) => dto.toModel()).toList();
  }
}
