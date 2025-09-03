import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:projet_ville/Pages/detail_page.dart';

import '../Place.dart';

class NavigatorHelper{
  static void toDetail({required BuildContext ctx,required Place place}){
    final DetailPage page=DetailPage(place: place);
    final MaterialPageRoute route=MaterialPageRoute(builder: (ctx)=>page);
    Navigator.push(ctx, route);
  }
}