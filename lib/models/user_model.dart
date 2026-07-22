/// UserModel : représente l'utilisateur tel qu'il est utilisé
/// à l'intérieur de l'application (couche Model du MVVM).
///
/// Il est volontairement indépendant du format brut renvoyé par l'API :
/// c'est le rôle du UserDto de faire la conversion JSON -> UserModel.
class UserModel {
  final int id;
  final String fullName;
  final String username;
  final String email;
  final String city;

  const UserModel({
    required this.id,
    required this.fullName,
    required this.username,
    required this.email,
    required this.city,
  });

  /// Initiale utilisée pour l'avatar dans la liste (logique d'affichage
  /// simple qu'on garde dans le Model car elle dérive uniquement des
  /// données, sans dépendre de Flutter/Widgets).
  String get initials =>
      fullName.isNotEmpty ? fullName.trim()[0].toUpperCase() : '?';
}
