import 'package:flutter/material.dart';
import 'drawing_page.dart';
import 'destination_selection_page.dart';
import 'package:ehon_app/drawing_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '絵本のたね',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => CharacterSelectPage(),
        '/drawing': (context) {
          final args =
              ModalRoute.of(context)!.settings.arguments
                  as Map<String, dynamic>;
          return DrawingPage(backgroundImage: args['backgroundImage']);
        },
        '/destination': (context) => DestinationSelectionPage(),
      },
    );
  }
}

class CharacterSelectPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('キャラクター選択')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 30,
                ),
                textStyle: const TextStyle(fontSize: 30),
              ),
              child: const Text('ねこ'),
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  '/drawing',
                  arguments: {'backgroundImage': 'neko.png'},
                );
              },
            ),
            SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 30,
                ),
                textStyle: const TextStyle(fontSize: 30),
              ),
              child: const Text('うさぎ'),
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  '/drawing',
                  arguments: {'backgroundImage': 'usagi.png'},
                );
              },
            ),
            SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 30,
                ),
                textStyle: const TextStyle(fontSize: 30),
              ),
              child: const Text('とり'),
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  '/drawing',
                  arguments: {'backgroundImage': ''},
                );
              },
            ),
            SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 30,
                ),
                textStyle: const TextStyle(fontSize: 30),
              ),
              child: const Text('おんなのこ'),
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  '/drawing',
                  arguments: {'backgroundImage': ''},
                );
              },
            ),
            SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 30,
                ),
                textStyle: const TextStyle(fontSize: 30),
              ),
              child: const Text('おとこのこ'),
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  '/drawing',
                  arguments: {'backgroundImage': ''},
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
