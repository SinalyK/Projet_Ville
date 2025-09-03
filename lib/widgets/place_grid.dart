import 'package:flutter/material.dart';
import 'package:projet_ville/servies/navigator.dart';

import '../Place.dart';

class PlaceGrid extends StatelessWidget{
  
  final Place place;
  final int index;
  const PlaceGrid(this.place,this.index,{super.key});
  
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (()=>NavigatorHelper.toDetail(ctx:context,place: place)),
      child: Card(
        margin: const EdgeInsets.all(8),
          elevation: 7,
        child: Column(
          children: [
            Expanded(child:Image.asset(place.getFolderPath(),fit: BoxFit.cover,)),
            Text(place.name,style: const TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold
            ),)
          ],
        ),
      ),
    );
  }
}