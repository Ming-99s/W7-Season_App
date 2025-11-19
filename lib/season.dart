import 'package:flutter/material.dart';
import 'seasonButton.dart';

class SeasonCard extends StatelessWidget {
  final List<String> countries;
  const SeasonCard({super.key,required this.countries});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        border: Border.all(width: 0.5, color: Colors.black),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'SEASONS',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 5),

          Row(
            children: countries.map((c)=>
            Seasonbutton(country: c)
              
            ).toList()
              
            
          ),
        ],
      ),
    );
  }
}




