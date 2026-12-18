
import 'package:flutter/material.dart';

class Block extends StatelessWidget {
  const Block(
    this.title,
    this.image,
    this.description, {
    super.key,
    required this.colour,
  });

  final String title;
  final String image;
  final String description;
  final Color colour;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colour,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            image,
            width: 99,
            height: 99,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 10),
          Text(description),
        ],
      ),
    );
  }
}
