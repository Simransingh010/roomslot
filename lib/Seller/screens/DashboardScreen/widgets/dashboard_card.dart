import 'package:flutter/material.dart';
import 'package:hill_quest/utils/constants/sizes.dart';

class DashBoardCard extends StatelessWidget {
  const DashBoardCard({
    super.key,
    required this.title,
    required this.subtitle,
    this.onClick,
    this.color = Colors.grey,
    this.textColor = Colors.black,
  });

  final String title;
  final String subtitle;
  final Color color;
  final Color textColor;
  final VoidCallback? onClick;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmallScreen = constraints.maxWidth < 600;
        return GestureDetector(
          onTap: onClick,
          child: Container(
            width: isSmallScreen ? 100 : 140, // Add fixed width
            height: isSmallScreen ? 100 : 120,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(16.0),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  spreadRadius: 1,
                  blurRadius: 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            padding: EdgeInsets.all(isSmallScreen ? 12.0 : 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize:
                        isSmallScreen ? RSizes.fontSizeMd : RSizes.fontSizeLg,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                  overflow: TextOverflow.ellipsis, // Add overflow handling
                  maxLines: 1, // Limit to one line
                ),
                SizedBox(height: isSmallScreen ? 4.0 : 8.0),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize:
                        isSmallScreen ? RSizes.fontSizeLg : RSizes.fontSizeMd,
                    color: textColor,
                  ),
                  overflow: TextOverflow.ellipsis, // Add overflow handling
                  maxLines: 2, // Limit to two lines
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
