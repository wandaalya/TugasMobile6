import 'package:flutter/material.dart';
import 'package:pertemuan6/models/game.dart';
import 'package:pertemuan6/screens/detailpage.dart';

Widget buildGridview(){
  Game bebas = Game();
  return GridView.builder(
    itemCount: bebas.dataGame.length,
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      ), 
    itemBuilder: (context, index) {
      final tampung = bebas.dataGame[index];
      return GestureDetector(
        onTap: (){
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => DetailScreen(game: tampung),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child:Image.network(
                tampung['poster']!,
                //fit: BoxFit.cover,
              ),
            ),
            Text(
              tampung['judul']!,
              textAlign:TextAlign.center ,
            )
          ],
        ),
      );
    },
  );
}