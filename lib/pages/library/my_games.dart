import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../../entities/game.dart';
import 'my_game_info.dart';

class MyGames extends StatefulWidget {
  const MyGames({super.key});

  @override
  State<MyGames> createState() => _MyGamesState();
}

class _MyGamesState extends State<MyGames> {
  final List<Game> _games = [];
  final String _baseUrl = "10.0.2.2:9090";
  final String _userId = "68ea1573be457e522114c9e0";
  late Future<bool> _fetchedGames;

  Future<bool> _fetchGames() async {
    final response = await http.get(Uri.http(_baseUrl, "/library/$_userId"));
    if (response.statusCode == 200) {
      final List<dynamic> gamesFromServer = json.decode(response.body);
      for (var element in gamesFromServer) {
        _games.add(Game(
          element['image'],
          element['title'],
          element['description'],
          int.parse(element['price'].toString()),
          int.parse(element['quantity'].toString()),
        ));
      }
    }
    return true;
  }

  @override
  void initState() {
    _fetchedGames = _fetchGames();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _fetchedGames,
      builder: (BuildContext context, AsyncSnapshot<bool> snapshot) {
        if (snapshot.hasData) {
          return GridView.builder(
            itemCount: _games.length,
            itemBuilder: (BuildContext context, int index) {
              return MyGameInfo(_games[index]);
            },
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 5,
              crossAxisSpacing: 5,
              mainAxisExtent: 120,
            ),
          );
        } else {
          return const Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}
