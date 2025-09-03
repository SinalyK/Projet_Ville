import 'package:flutter/material.dart';
import 'package:projet_ville/widgets/place_tile.dart';

import '../Place.dart';

class ListWidget extends StatelessWidget{
  final List<Place> places;
  const ListWidget({super.key,required this.places});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        itemBuilder: ((ctx,index)=>PlaceTile(place: places[index],index: index+1,)),
        separatorBuilder: ((ctx,index)=> const Divider(
          color: Colors.lightBlue,
          indent: 16,
          endIndent: 16,
        )),
        itemCount: places.length,
    );
  }
}