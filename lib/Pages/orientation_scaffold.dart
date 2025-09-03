import 'package:flutter/material.dart';
import 'package:projet_ville/model/data_source.dart';
import 'package:projet_ville/widgets/grid.dart';
import 'package:projet_ville/widgets/list.dart';
class OrientationScaffold extends StatelessWidget{
  const OrientationScaffold({super.key});


  @override
  Widget build(BuildContext context) {
    final Orientation orientation=MediaQuery.of(context).orientation;
    final places=DataSource().allPlaces();
    return Scaffold(
      appBar: AppBar(
        title: const Text("Marseille"),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: orientation==Orientation.portrait
      ?ListWidget(places: places,)
          : GridWidget(places: places,)
    );
  }
}