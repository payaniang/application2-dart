import 'package:flutter/material.dart';

class EndDrawerPerso extends StatefulWidget {
  const EndDrawerPerso({super.key});

  @override
  State<EndDrawerPerso> createState() => _EndDrawerPersoState();
}

class _EndDrawerPersoState extends State<EndDrawerPerso> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: <Widget>[
          SizedBox(
            height: 120,
            child: DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),
              child: const Text('Menu'),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            tileColor: Theme.of(context).colorScheme.secondary,
            title: const Text('Accueil'),
            onTap: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/page-accueil',
                (route) => false,
              );
            },
          ),
          Divider(
            color: Theme.of(context).colorScheme.tertiary,
            thickness: 2,
          ),
          ListTile(
            leading: const Icon(Icons.info),
            tileColor: Theme.of(context).colorScheme.secondary,
            title: const Text('Détail'),
            onTap: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/page-detail',
                (route) => false,
              );
            },
          ),
          Divider(
            color: Theme.of(context).colorScheme.tertiary,
            thickness: 2,
          ),
          ListTile(
            leading: const Icon(Icons.store),
            tileColor: Theme.of(context).colorScheme.secondary,
            title: const Text('Boutique'),
            onTap: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/page-boutique',
                (route) => false,
              );
            },
          ),
          Divider(
            color: Theme.of(context).colorScheme.tertiary,
            thickness: 2,
          ),
          ListTile(
            leading: const Icon(Icons.add),
            tileColor: Theme.of(context).colorScheme.secondary,
            title: const Text('Compteur'),
            onTap: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/page-compteur',
                (route) => false,
              );
            },
          ),
          Divider(
            color: Theme.of(context).colorScheme.tertiary,
            thickness: 2,
          ),
        ],
      ),
    );
  }
}
