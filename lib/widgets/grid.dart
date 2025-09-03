import 'package:flutter/material.dart';
import 'package:projet_ville/widgets/place_grid.dart';

import '../Place.dart';

class GridWidget extends StatelessWidget{

  final List<Place>places;

  const GridWidget({super.key,required this.places});
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3,childAspectRatio: 1),
        itemBuilder: ((context,index)=> PlaceGrid(places[index], index+1)),
      itemCount: places.length,
    );
  }
}