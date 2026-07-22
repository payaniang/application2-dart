import '../models/user_model.dart';

/// UserDto (Data Transfer Object) : reflète EXACTEMENT la structure JSON
/// renvoyée par l'API distante (https://jsonplaceholder.typicode.com/users).
///
/// Rôle : isoler le Model de tout changement de format côté API.
/// Si l'API change ses noms de champs, seul ce fichier est impacté,
/// jamais le UserModel ni le reste de l'application.
class UserDto {
  final int id;
  final String name;
  final String username;
  final String email;
  final String cityName;

  UserDto({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.cityName,
  });

  /// Construit un UserDto à partir d'une Map JSON brute.
  factory UserDto.fromJson(Map<String, dynamic> json) {
    return UserDto(
      id: json['id'] as int,
      name: json['name'] as String? ?? '',
      username: json['username'] as String? ?? '',
      email: json['email'] as String? ?? '',
      // La ville est imbriquée : address.city
      cityName: (json['address']?['city'] as String?) ?? 'Inconnue',
    );
  }

  /// Conversion DTO -> Model métier utilisé par le reste de l'app.
  UserModel toModel() {
    return UserModel(
      id: id,
      fullName: name,
      username: username,
      email: email,
      city: cityName,
    );
  }
}
