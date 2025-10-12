import 'package:flutter/material.dart';

import '../basket/basket.dart';
import '../home/home.dart';
import '../library/my_games.dart';

class NavTab extends StatefulWidget {
  const NavTab({super.key});

  @override
  State<NavTab> createState() => _NavTabState();
}

class _NavTabState extends State<NavTab> {
  final List<Widget> _interfaces = const [Home(), MyGames(), Basket()];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("G-Store ESPRIT"),
          bottom: TabBar(
            tabs: [
              Tab(
                icon: const Icon(Icons.home),
                text: "Store",
              ),
              Tab(
                icon: const Icon(Icons.list_alt_outlined),
                text: "Bibliothèque",
              ),
              Tab(
                icon: const Icon(Icons.shopping_basket),
                text: "panier",
              )
            ],
          ),
        ),
        drawer: Drawer(
          child: Column(
            children: [
              AppBar(
                title: const Text("G-Stoer ESPRIT"),
                automaticallyImplyLeading: false,
              ),
              ListTile(
                leading: const Icon(Icons.edit),
                title: const Text("Modifier le profil"),
                onTap: () {
                  Navigator.pushNamed(context, "/home/editProfile");
                },
              ),
              ListTile(
                leading: const Icon(Icons.file_download_outlined),
                title: const Text("Navigation en bas"),
                onTap: () {
                  Navigator.pushReplacementNamed(context, "/navBottom");
                },
              ),
              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text("Se déconnecter"),
                onTap: () {
                  Navigator.pushReplacementNamed(context, "/");
                },
              )
            ],
          ),
        ),
        body: TabBarView(children: _interfaces),
      ),
    );
  }
}
