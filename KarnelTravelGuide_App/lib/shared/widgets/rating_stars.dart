import 'package:flutter/material.dart';
import '../../app/theme.dart';

class RatingStars extends StatelessWidget {
  const RatingStars({
    super.key,
    required this.rating,
    this.size = 15,
    this.showLabel = false,
  });

  final double rating;
  final double size;
  final bool showLabel;

  @override
  Widget build(BuildContext context) {
    final fullStars = rating.floor().clamp(0, 5);
    final hasHalf = (rating - fullStars) >= 0.5 && fullStars < 5;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (int i = 0; i < 5; i++)
          Icon(
            i < fullStars
                ? Icons.star_rounded
                : (i == fullStars && hasHalf ? Icons.star_half_rounded : Icons.star_outline_rounded),
            color: AppColors.accent,
            size: size,
          ),
        if (showLabel) ...[
          const SizedBox(width: 4),
          Text(
            rating.toStringAsFixed(1),
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 12.5,
              color: AppColors.primary,
            ),
          ),
        ],
      ],
    );
  }
}
