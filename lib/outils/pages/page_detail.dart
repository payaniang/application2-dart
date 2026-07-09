import 'package:app_api_rest_boutique/components/end_drawer_perso.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PageDetail extends StatelessWidget {
  final String name;
  final String email;
  final String avatarUrl;
  final String phone;

  const PageDetail({
    super.key,
    required this.name,
    required this.email,
    required this.avatarUrl,
    required this.phone,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      endDrawer: const EndDrawerPerso(),
      appBar: AppBar(
        title: const Text('Détail'),
      ),
      body: SafeArea(
        child: Center(
          child: Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(
                color: theme.colorScheme.primary,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Builder(builder: (context) {
                  final theme = Theme.of(context);
                  return CircleAvatar(
                    radius: 50,
                    backgroundColor: theme.colorScheme.onPrimary.withAlpha((0.06 * 255).toInt()),
                    child: ClipOval(
                      child: avatarUrl.startsWith('assets/')
                          ? SvgPicture.asset(
                              avatarUrl,
                              width: 100,
                              height: 100,
                              fit: BoxFit.cover,
                            )
                          : Image.network(
                              avatarUrl,
                              width: 100,
                              height: 100,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(
                                  Icons.person,
                                  size: 48,
                                  color: theme.colorScheme.onPrimary,
                                );
                              },
                            ),
                    ),
                  );
                }),
                const SizedBox(height: 16),
                Text(
                  name,
                  style: theme.textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  'Email : $email',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  'Téléphone : $phone',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: theme.colorScheme.secondaryContainer,
                  ),
                  child: const Text(
                    'Détails complémentaires :\n\nCette section montre les informations supplémentaires de la personne, telles que l’adresse, la fonction ou les services associés.',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
