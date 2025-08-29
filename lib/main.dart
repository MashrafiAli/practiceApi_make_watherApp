import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:weather_app_flutter/screen/weatherScreen.dart';

void main(){
  runApp(WeatherApp());
}

class WeatherApp extends StatelessWidget{
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
   return MaterialApp(
     theme: ThemeData(

       textTheme: TextTheme(
         titleLarge: TextStyle(color: Colors.white),
         displayLarge: TextStyle(color: Colors.white),
          displayMedium: TextStyle(color: Colors.white),
          displaySmall: TextStyle(color: Colors.white),
         bodyLarge: TextStyle(color: Colors.white)

       )
     ),
     home: WeatherScreen(),
   );
  }

}