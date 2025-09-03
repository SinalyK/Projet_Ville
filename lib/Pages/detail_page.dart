import 'package:flutter/material.dart';

import '../Place.dart';

class DetailPage extends StatelessWidget{
  final Place place;
  const DetailPage({super.key,required this.place});

  List<Widget> children(Size size,bool isPortrait){
    return [
      Image.asset(
          place.getFolderPath(),
        fit: BoxFit.cover,
        height: isPortrait ? size.height/2.5:size.height,
        width: isPortrait ? size.width:size.width/3,
      ),
      isPortrait
          ?Padding(padding: const EdgeInsets.all(15),
        child: Text(place.desc),
      ) :Expanded(child:
        Padding(padding: const EdgeInsets.all(8),
        child: Text(place.desc),
        )
      )
    ];
  }

  @override
  Widget build(BuildContext context) {
    final Size size=MediaQuery.of(context).size;
    final Orientation orientation=MediaQuery.of(context).orientation;
    final bool isPortait=orientation==Orientation.portrait;

    return Scaffold(
      appBar: AppBar(
        title: Text(place.name),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        child: isPortait
        ?Column(children: children(size,isPortait),)
        :Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: children(size,isPortait),),
      ),
    );
  }

}