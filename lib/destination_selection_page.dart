import 'package:flutter/material.dart';

class DestinationSelectionPage extends StatelessWidget {
  final List<String> destinations = ['つき', 'やま', 'こや', 'だいち'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('目的地選択')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: Wrap(
            spacing: 20,
            runSpacing: 20,
            children: destinations.map((dest) {
              return ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(
                    context,
                    '/drawing',
                    arguments: {
                      'backgroundImage': _mapDestinationToImage(dest),
                    },
                  );
                },
                child: Text(dest, style: TextStyle(fontSize: 24)),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(160, 80), // 修飾語ボタンと同じサイズ
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  String _mapDestinationToImage(String destination) {
    switch (destination) {
      case 'つき':
        return 'tuki.png';
      case 'やま':
        return 'yama.png';
      case 'こや':
        return 'koya.png';
      case 'だいち':
        return 'daichi.png';
      default:
        return 'tuki.png';
    }
  }
}
