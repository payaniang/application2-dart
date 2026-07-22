import 'dart:convert';
import 'package:http/http.dart' as http;
import '../dto/user_dto.dart';

/// Service HTTP : seule couche autorisée à parler le "langage HTTP"
/// (URL, codes de statut, headers...). Le Repository ne connaît que
/// cette classe, jamais le package http directement.
class HttpUserService {
  final String baseUrl;
  final http.Client _client;

  HttpUserService({
    this.baseUrl = 'https://jsonplaceholder.typicode.com',
    http.Client? client,
  }) : _client = client ?? http.Client();

  /// Récupère la liste brute des utilisateurs depuis l'API distante
  /// et la convertit en liste de UserDto.
  Future<List<UserDto>> fetchUsers() async {
    final uri = Uri.parse('$baseUrl/users');
    final response = await _client.get(uri);

    if (response.statusCode != 200) {
      throw Exception(
        'Erreur serveur (${response.statusCode}) lors de la récupération '
        'des utilisateurs.',
      );
    }

    final List<dynamic> rawList = jsonDecode(response.body) as List<dynamic>;
    return rawList
        .map((json) => UserDto.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
