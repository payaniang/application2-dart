import 'package:flutter/material.dart';
import '../../models/user_model.dart';

/// UserTile : widget purement visuel (couche View).
/// Reçoit un UserModel déjà prêt et se contente de l'afficher.
/// Aucune logique métier ni appel réseau ici.
class UserTile extends StatelessWidget {
  final UserModel user;

  const UserTile({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: CircleAvatar(
          child: Text(user.initials),
        ),
        title: Text(user.fullName),
        subtitle: Text('${user.email}\n${user.city}'),
        isThreeLine: true,
        trailing: Text('@${user.username}'),
      ),
    );
  }
}
