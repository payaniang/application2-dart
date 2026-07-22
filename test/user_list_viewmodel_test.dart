import 'package:flutter_test/flutter_test.dart';
import 'package:annuaire_utilisateurs/repositories/fake_user_repository.dart';
import 'package:annuaire_utilisateurs/viewmodels/user_list_viewmodel.dart';
import 'package:annuaire_utilisateurs/viewmodels/view_state.dart';

/// Ce test illustre l'intérêt principal du MVVM + Repository abstrait :
/// on teste toute la logique (chargement, filtrage) SANS réseau,
/// SANS widget Flutter, juste en injectant FakeUserRepository.
void main() {
  group('UserListViewModel', () {
    test('loadUsers() passe par loading puis loaded avec des données', () async {
      final viewModel = UserListViewModel(
        repository: FakeUserRepository(simulatedDelay: Duration.zero),
      );

      expect(viewModel.state, ViewState.initial);

      final future = viewModel.loadUsers();
      expect(viewModel.state, ViewState.loading);

      await future;
      expect(viewModel.state, ViewState.loaded);
      expect(viewModel.users, isNotEmpty);
    });

    test('updateSearchQuery() filtre correctement la liste', () async {
      final viewModel = UserListViewModel(
        repository: FakeUserRepository(simulatedDelay: Duration.zero),
      );
      await viewModel.loadUsers();

      viewModel.updateSearchQuery('Dakar');

      expect(viewModel.users, isNotEmpty);
      expect(
        viewModel.users.every((u) => u.city.contains('Dakar')),
        isTrue,
      );
    });

    test('recherche sans résultat renvoie une liste vide', () async {
      final viewModel = UserListViewModel(
        repository: FakeUserRepository(simulatedDelay: Duration.zero),
      );
      await viewModel.loadUsers();

      viewModel.updateSearchQuery('ZzzIntrouvable');

      expect(viewModel.users, isEmpty);
    });
  });
}
