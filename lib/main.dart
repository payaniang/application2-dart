import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'repositories/api_user_repository.dart';
import 'repositories/fake_user_repository.dart';
import 'repositories/user_repository.dart';
import 'viewmodels/user_list_viewmodel.dart';
import 'views/user_list_view.dart';

/// Bascule manuelle entre les deux implémentations de UserRepository.
///
/// - false -> ApiUserRepository : utilise la vraie API REST
///   (https://jsonplaceholder.typicode.com/users)
/// - true  -> FakeUserRepository : données factices, utile en cours,
///   en démo hors-ligne, ou pendant le développement de l'UI.
///
/// C'est exactement l'intérêt du pattern Repository + abstraction :
/// on change une seule ligne ici et RIEN d'autre dans l'application
/// n'a besoin d'être modifié (ni le ViewModel, ni la View).
const bool useFakeRepository = false;

void main() {
  runApp(const AnnuaireUtilisateursApp());
}

class AnnuaireUtilisateursApp extends StatelessWidget {
  const AnnuaireUtilisateursApp({super.key});

  @override
  Widget build(BuildContext context) {
    final UserRepository repository =
        useFakeRepository ? FakeUserRepository() : ApiUserRepository();

    return ChangeNotifierProvider(
      create: (_) => UserListViewModel(repository: repository),
      child: MaterialApp(
        title: 'Annuaire des utilisateurs',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorSchemeSeed: Colors.indigo,
          useMaterial3: true,
        ),
        home: const UserListView(),
      ),
    );
  }
}
