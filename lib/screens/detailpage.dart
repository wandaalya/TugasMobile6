import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final Map game;

  const DetailScreen({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(game['judul']),
        backgroundColor: const Color.fromARGB(255, 123, 177, 94),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.network(game['poster']),
            const SizedBox(height: 20),

            // Kalau belum ada sinopsis, isi default dulu
            Text(
              game['sinopsis'] ?? 'Belum ada sinopsis.',
              style: const TextStyle(fontSize: 16),
            )
          ],
        ),
      ),
    );
  }
}
