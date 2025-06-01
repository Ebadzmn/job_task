
import 'package:flutter/material.dart';
class Continue_card_widget extends StatelessWidget {
  const Continue_card_widget({
    super.key,
    required this.ImageUrl,
    required this.Title,
    required this.progress,
  });

  final String ImageUrl;
  final String Title;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            Container(
              height: 95,
              width: 175,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(ImageUrl, fit: BoxFit.cover),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              child: Container(
                height: 4,
                width: 175 * progress.clamp(0.0, 1.0),
                color: Colors.red,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        SizedBox(
          width: 200,
          child: Text(
            Title,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.white,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ],
    );
  }
}
