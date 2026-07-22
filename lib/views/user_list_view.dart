import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/user_list_viewmodel.dart';
import '../viewmodels/view_state.dart';
import 'widgets/user_tile.dart';

/// UserListView : couche View de l'écran principal.
///
/// Règle MVVM respectée ici : cette classe ne fait AUCUN calcul métier,
/// ne parle jamais directement au repository ni au service HTTP.
/// Elle se contente de :
///   1. lire l'état exposé par le ViewModel (via Provider/Consumer),
///   2. traduire cet état en widgets Flutter.
class UserListView extends StatefulWidget {
  const UserListView({super.key});

  @override
  State<UserListView> createState() => _UserListViewState();
}

class _UserListViewState extends State<UserListView> {
  @override
  void initState() {
    super.initState();
    // Déclenche le chargement initial une fois le widget monté.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserListViewModel>().loadUsers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Annuaire des utilisateurs')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Rechercher (nom ou ville)',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) =>
                  context.read<UserListViewModel>().updateSearchQuery(value),
            ),
          ),
          Expanded(
            child: Consumer<UserListViewModel>(
              builder: (context, viewModel, _) {
                switch (viewModel.state) {
                  case ViewState.initial:
                  case ViewState.loading:
                    return const Center(child: CircularProgressIndicator());

                  case ViewState.error:
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.error_outline,
                                color: Colors.red, size: 42),
                            const SizedBox(height: 8),
                            Text(
                              'Erreur : ${viewModel.errorMessage}',
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: () => viewModel.loadUsers(),
                              child: const Text('Réessayer'),
                            ),
                          ],
                        ),
                      ),
                    );

                  case ViewState.loaded:
                    final users = viewModel.users;
                    if (users.isEmpty) {
                      return const Center(
                          child: Text('Aucun utilisateur trouvé.'));
                    }
                    return RefreshIndicator(
                      onRefresh: viewModel.loadUsers,
                      child: ListView.builder(
                        itemCount: users.length,
                        itemBuilder: (context, index) =>
                            UserTile(user: users[index]),
                      ),
                    );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
