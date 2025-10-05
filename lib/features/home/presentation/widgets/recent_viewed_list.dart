// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class RecentViewedList extends StatelessWidget {
  const RecentViewedList({super.key});

  final List<String> imagePath = const [
    'assets/images/recent1.png',
    'assets/images/recent2.png',
    'assets/images/recent3.png',
    'assets/images/recent4.png',
    'assets/images/recent5.png',
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90, // height for the entire list
      child: ListView.builder(
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemCount: imagePath.length,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemBuilder: (context, index) {
          return Container(
            padding: const EdgeInsets.all(6), // white border thickness
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: CircleAvatar(
              radius: 45, // adjust based on your layout
              backgroundImage: AssetImage(imagePath[index]),
              backgroundColor: Colors.grey[200],
            ),
          );
        },
      ),
    );
  }
}
