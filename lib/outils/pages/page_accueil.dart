import 'package:app_api_rest_boutique/components/end_drawer_perso.dart';
import 'package:app_api_rest_boutique/outils/pages/page_detail.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  final List<Map<String, String>> data = [
    {
      'name': 'Fatou Sarr',
      'email': 'fatou.sarr@example.com',
      'avatar': 'assets/images/user1.svg',
      'phone': '+221 77 000 0001',
    },
    {
      'name': 'Paya Niang',
      'email': 'paya.niang@example.com',
      'avatar': 'assets/images/user2.svg',
      'phone': '+221 77 000 0002',
    },
    {
      'name': 'Mr Harona',
      'email': 'mr.harona@example.com',
      'avatar': 'assets/images/user3.svg',
      'phone': '+221 77 000 0003',
    },
    {
      'name': 'Amine El Idrissi',
      'email': 'amine@example.com',
      'avatar': 'assets/images/user4.svg',
      'phone': '+212 600 000 001',
    },
    {
      'name': 'Sara Nabil',
      'email': 'sara@example.com',
      'avatar': 'assets/images/user5.svg',
      'phone': '+212 600 000 002',
    },
    {
      'name': 'Meryem Ouh',
      'email': 'meryem@example.com',
      'avatar': 'assets/images/user6.svg',
      'phone': '+212 600 000 003',
    },
  ];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
    });

    await Future.delayed(const Duration(milliseconds: 600));

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      endDrawer: const EndDrawerPerso(),
      appBar: AppBar(
        title: const Text('Page Accueil'),
        backgroundColor: theme.appBarTheme.backgroundColor,
        foregroundColor: theme.appBarTheme.foregroundColor,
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
            child: _isLoading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : data.isNotEmpty
                    ? SizedBox(
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height * 0.7,
                        child: ListView.separated(
                          itemCount: data.length,
                          separatorBuilder: (context, index) {
                            return Divider(
                              color: theme.colorScheme.tertiary,
                              thickness: 2,
                            );
                          },
                          itemBuilder: (context, index) {
                            final user = data[index];
                            return ListTile(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => PageDetail(
                                      name: user['name']!,
                                      email: user['email']!,
                                      avatarUrl: user['avatar']!,
                                      phone: user['phone']!,
                                    ),
                                  ),
                                );
                              },
                              leading: Builder(builder: (context) {
                                final theme = Theme.of(context);
                                return CircleAvatar(
                                  radius: 30,
                                  backgroundColor: theme.colorScheme.onPrimary.withAlpha((0.06 * 255).toInt()),
                                  child: ClipOval(
                                    child: user['avatar']!.startsWith('assets/')
                                        ? SvgPicture.asset(
                                            user['avatar']!,
                                            width: 60,
                                            height: 60,
                                            fit: BoxFit.cover,
                                          )
                                        : Image.network(
                                            user['avatar']!,
                                            width: 60,
                                            height: 60,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) {
                                              return Icon(
                                                Icons.person,
                                                color: theme.colorScheme.onPrimary,
                                              );
                                            },
                                          ),
                                  ),
                                );
                              }),
                              title: Text(user['name']!.toString()),
                              subtitle: Text(user['email']!.toString()),
                            );
                          },
                        ),
                      )
                    : Center(
                        child: Text(
                          'Aucune donnée disponible',
                          style: theme.textTheme.headlineMedium,
                          textAlign: TextAlign.center,
                        ),
                      ),
          ),
        ),
      ),
    );
  }
}
