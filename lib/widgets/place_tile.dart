import 'package:flutter/material.dart';
import 'package:projet_ville/servies/navigator.dart';

import '../Place.dart';

class PlaceTile extends StatelessWidget{

  final Place place;
  final int index;
  const PlaceTile({super.key,required this.place,required this.index});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(place.name,style:
        const TextStyle(
        color: Colors.blue,
        fontWeight: FontWeight.bold
      ),
      ),
      leading: CircleAvatar(
        backgroundColor: Colors.lightBlue,
        child: Text("$index",style: const TextStyle(
          color: Colors.white
        ),),
      ),
      trailing: Image.asset(place.getFolderPath(),
      width: MediaQuery.of(context).size.width/3,
        fit: BoxFit.cover,
      ),
      onTap: (()=>NavigatorHelper.toDetail(ctx:context,place: place)),
    );
  }
}