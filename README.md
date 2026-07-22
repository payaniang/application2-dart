# Annuaire d'utilisateurs — Mini-projet MVVM (Flutter & Dart)

Mini-projet réalisé dans le cadre du devoir individuel sur l'architecture
MVVM en Flutter (ISEP-AT). L'application affiche une liste d'utilisateurs
récupérée depuis une API REST, avec recherche par nom ou par ville.

## Architecture

```
lib/
├── models/
│   └── user_model.dart         # Model : UserModel, données métier de l'app
├── dto/
│   └── user_dto.dart           # UserDto : parsing JSON <-> UserModel
├── services/
│   └── http_user_service.dart  # Service HTTP : appels réseau bruts (GET)
├── repositories/
│   ├── user_repository.dart        # Contrat abstrait
│   ├── api_user_repository.dart    # Implémentation réelle (API REST)
│   └── fake_user_repository.dart   # Implémentation factice (tests/démo)
├── viewmodels/
│   ├── view_state.dart             # États : initial / loading / loaded / error
│   └── user_list_viewmodel.dart    # ViewModel : logique de présentation
├── views/
│   ├── user_list_view.dart         # View : écran principal
│   └── widgets/
│       └── user_tile.dart          # View : composant réutilisable
└── main.dart                       # Point d'entrée + injection du repository
```

### Flux de données (unidirectionnel)

```
API REST (JSON)
   │  fetchUsers()
   ▼
HttpUserService          (Service HTTP)
   │  renvoie des UserDto
   ▼
ApiUserRepository        (implémente UserRepository)
   │  .toModel() : UserDto -> UserModel
   ▼
UserListViewModel         (ChangeNotifier)
   │  notifyListeners()
   ▼
UserListView              (Consumer<UserListViewModel>)
```

### Pourquoi cette séparation ?

- **Model / DTO** : le DTO absorbe les changements de format de l'API ;
  le reste de l'app ne manipule que des `UserModel` stables.
- **Repository abstrait** : le ViewModel dépend de `UserRepository`
  (interface), jamais d'une implémentation concrète. On peut donc
  brancher `ApiUserRepository` en production et `FakeUserRepository`
  en test/démo, en changeant une seule ligne (`main.dart`).
- **ViewModel** : ne contient aucun `Widget`, aucun `BuildContext`.
  Il expose un état (`ViewState`) et une liste filtrée ; c'est
  testable unitairement sans lancer l'UI (voir `test/`).
- **View** : ne fait que lire l'état du ViewModel et l'afficher.
  Aucune logique métier, aucun appel réseau direct.

## API utilisée

`https://jsonplaceholder.typicode.com/users` (API REST publique et
gratuite, format JSON standard), via `ApiUserRepository`.

## Lancer le projet

```bash
flutter pub get
flutter run
```

Pour basculer sur des données factices (sans réseau), dans `main.dart` :

```dart
const bool useFakeRepository = true;
```

## Lancer les tests

```bash
flutter test
```

Les tests (`test/user_list_viewmodel_test.dart`) utilisent
`FakeUserRepository` pour valider la logique du ViewModel
(chargement, filtrage) sans dépendance réseau.
