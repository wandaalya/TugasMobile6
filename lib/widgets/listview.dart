import 'package:flutter/material.dart';
import 'package:pertemuan6/models/game.dart';
import 'package:pertemuan6/screens/detailpage.dart';

Widget buildListview(){
  Game bebas = Game();
  return ListView.builder(
    itemCount:bebas.dataGame.length,
    itemBuilder: (context, index){
      final tampung = bebas.dataGame[index];

      return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetailScreen(game: tampung),
            ),
          );
        },

        child: Card(                    // <— TETAP Card, TIDAK ADA YG DIUBAH
          margin: EdgeInsets.all(5),
          child: ListTile(              // <— TETAP ListTile
            leading: Image.network(
              tampung['poster'] ?? 'Tidak ada Gambar',
              width: 100,
              fit: BoxFit.cover,
            ),
            title: Text(tampung['judul']!),
          ),
        ),
      );
    },
  );
}
