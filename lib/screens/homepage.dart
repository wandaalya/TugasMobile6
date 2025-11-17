import 'package:flutter/material.dart';
import 'package:pertemuan6/widgets/gridview.dart';
import 'package:pertemuan6/widgets/listview.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar:AppBar(
          title: Text('Katalog Game'),
          backgroundColor: const Color.fromARGB(255, 123, 177, 94),
          centerTitle: true,
          bottom: TabBar(
            tabs: [
              Tab(
                icon: Icon(Icons.list),
                text: 'ListView',
              ),
              Tab(
                icon: Icon(Icons.grid_on),
                text: 'GridView',
              )
            ]
          ),
        ) ,
       body: TabBarView(
          children: [
            buildListview(),
            buildGridview(),
          ]
        ), 
      )
    );
  }
}