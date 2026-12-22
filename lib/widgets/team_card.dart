import 'package:flutter/material.dart';
import 'score_button.dart';

class TeamCard extends StatelessWidget {
  final String teamName;
  final String teamLabel;
  final int score;
  final Color color;
  final Function(int) onAddPoints;

  const TeamCard({
    super.key,
    required this.teamName,
    required this.teamLabel,
    required this.score,
    required this.color,
    required this.onAddPoints,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFF151F32),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: color.withOpacity(0.35),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.08),
            blurRadius: 25,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Team Icon
          Container(
            height: 55,
            width: 55,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.groups_rounded,
              color: color,
              size: 30,
            ),
          ),

          const SizedBox(height: 15),

          Text(
            teamName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            teamLabel,
            style: const TextStyle(
              color: Colors.white54,
              fontSize: 12,
              letterSpacing: 1.5,
            ),
          ),

          const SizedBox(height: 25),

          // Score
          FittedBox(
            child: Text(
              '$score',
              style: TextStyle(
                color: color,
                fontSize: 100,
                fontWeight: FontWeight.w900,
                height: 1,
              ),
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'TOTAL POINTS',
            style: TextStyle(
              color: Colors.white38,
              fontSize: 11,
              letterSpacing: 2,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 25),

          // Score Buttons
          ...[1, 2, 3].map(
            (points) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ScoreButton(
                points: points,
                color: color,
                onPressed: () => onAddPoints(points),
              ),
            ),
          ),
        ],
      ),
    );
  }
}