import 'package:flutter/material.dart';

class ScoreButton extends StatelessWidget {
  final int points;
  final Color color;
  final VoidCallback onPressed;

  const ScoreButton({
    super.key,
    required this.points,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color.withOpacity(0.12),
          foregroundColor: color,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(
              color: color.withOpacity(0.4),
            ),
          ),
        ),
        child: Text(
          '+ $points Point${points > 1 ? 's' : ''}',
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}