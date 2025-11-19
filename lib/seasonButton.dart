import 'package:flutter/material.dart';

const List<String> images = [
  'fall.png',
  'Spring.png',
  'Summer.png',
  'Winter.png',
];

class Seasonbutton extends StatefulWidget {
  final String country;
  const Seasonbutton({super.key, required this.country});

  @override
  State<Seasonbutton> createState() => _SeasonbuttonState();
}

class _SeasonbuttonState extends State<Seasonbutton> {
  int currentImageIndex = 0;

  void next() {
    setState(() {
      if (currentImageIndex < images.length - 1) {
        currentImageIndex += 1;
      } else {
        currentImageIndex = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: next,

        child: Container(
          padding: EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            border: Border.all(width: 0.5, color: Colors.black),
            color: Colors.white,
          ),
          margin: EdgeInsets.fromLTRB(5, 0, 5, 0),
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(width: 0.5, color: Colors.black),
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: 300),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(30),

                    child: Image.asset(images[currentImageIndex]),
                  ),
                ),
              ),

              SizedBox(height: 5),
              Text(widget.country),
            ],
          ),
        ),
      ),
    );
  }
}
