import 'package:flutter/material.dart';

class DestinationsCard extends StatelessWidget {
  final String image, title;
  const DestinationsCard({super.key, required this.image, required this.title});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
          child: Positioned.fill(
            child: Image.network(
              height: double.infinity,
              width: double.infinity,
              image,

              fit: BoxFit.fill,
            ),
          ),
        ),

        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Colors.black12,
            ),
          ),
        ),

        Positioned(
          bottom: 10,
          left: 10,
          child: Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
