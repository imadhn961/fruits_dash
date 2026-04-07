import 'package:flutter/material.dart';
import 'package:fruits_dashboard/featured/home/presentation/view/home.dart';

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case Home.routeName:
      return MaterialPageRoute(builder: (context) => Home());

    default:
      return MaterialPageRoute(builder: (context) => Scaffold());
  }
}
