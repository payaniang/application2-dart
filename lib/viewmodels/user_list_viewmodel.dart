import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../repositories/user_repository.dart';
import 'view_state.dart';

/// UserListViewModel : cœur de l'architecture MVVM.
///
/// - Ne connaît AUCUN widget Flutter (pas de BuildContext, pas de Text()...).
/// - Ne connaît que UserRepository (abstrait) : il ignore si les données
///   viennent de l'API réelle ou d'un FakeUserRepository.
/// - Expose son état via ChangeNotifier : la View s'abonne et se
///   reconstruit automatiquement à chaque notifyListeners().
class UserListViewModel extends ChangeNotifier {
  final UserRepository _repository;

  UserListViewModel({required UserRepository repository})
      : _repository = repository;

  ViewState _state = ViewState.initial;
  ViewState get state => _state;

  List<UserModel> _users = [];
  String _errorMessage = '';
  String _searchQuery = '';

  String get errorMessage => _errorMessage;

  /// Liste filtrée exposée à la View (recherche par nom ou ville).
  List<UserModel> get users {
    if (_searchQuery.isEmpty) return _users;
    final query = _searchQuery.toLowerCase();
    return _users
        .where((u) =>
            u.fullName.toLowerCase().contains(query) ||
            u.city.toLowerCase().contains(query))
        .toList();
  }

  /// Charge (ou recharge) la liste des utilisateurs depuis le repository.
  Future<void> loadUsers() async {
    _state = ViewState.loading;
    notifyListeners();

    try {
      _users = await _repository.getUsers();
      _state = ViewState.loaded;
    } catch (e) {
      _errorMessage = e.toString();
      _state = ViewState.error;
    }
    notifyListeners();
  }

  /// Met à jour le texte de recherche et rafraîchit la liste filtrée.
  void updateSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }
}
