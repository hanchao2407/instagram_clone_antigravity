import 'package:flutter/material.dart';
import 'package:instagram_clone/utils/colors.dart';

class StoryCircle extends StatelessWidget {
  final String username;
  final String imageUrl;
  final bool isLive;

  const StoryCircle({
    super.key,
    required this.username,
    required this.imageUrl,
    this.isLive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF833AB4), // Purple
                  Color(0xFFF77737), // Orange
                  Color(0xFFE1306C), // Red
                  Color(0xFFC13584), // Magenta
                ],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
            ),
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: mobileBackgroundColor,
              ),
              child: CircleAvatar(
                radius: 30,
                backgroundColor: secondaryColor,
                backgroundImage: NetworkImage(imageUrl),
                onBackgroundImageError: (_, __) {},
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            username,
            style: const TextStyle(fontSize: 12, color: primaryColor),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
