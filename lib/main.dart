import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'season.dart';
void main() => runApp(
  DevicePreview(
    builder: (context) => MyWidget() // Wrap your app
  ),
);

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child:Padding(
            padding: EdgeInsetsGeometry.all(10),
            child: SeasonCard(countries: ['Cambodia','Franch','Philliphine',],),

          )
        )
          
      )
    );
  }
}