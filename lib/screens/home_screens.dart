import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/counter_cubit.dart';
import '../cubit/counter_state.dart';
import '../widgets/team_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<CounterCubit, CounterState>(
          builder: (context, state) {
            final cubit = context.read<CounterCubit>();

            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
              child: Column(
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.sports_basketball_rounded,
                        color: Color(0xFFFF9F43),
                        size: 30,
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        'SCORE BOARD',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 23,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'Track your game. Win together.',
                    style: TextStyle(color: Colors.white54, fontSize: 14),
                  ),

                  const SizedBox(height: 30),

                  // Total Score
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF1C2C46), Color(0xFF172238)],
                      ),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'TOTAL GAME SCORE',
                          style: TextStyle(
                            color: Colors.white54,
                            fontSize: 12,
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '${state.teamAPoints + state.teamBPoints}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 42,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Teams
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final isWide = constraints.maxWidth >= 0;

                      final teamA = TeamCard(
                        teamName: 'TEAM A',
                        teamLabel: 'HOME TEAM',
                        score: state.teamAPoints,
                        color: const Color(0xFF4DA3FF),
                        onAddPoints: (points) {
                          cubit.addPoints(team: 'A', points: points);
                        },
                      );

                      final teamB = TeamCard(
                        teamName: 'TEAM B',
                        teamLabel: 'AWAY TEAM',
                        score: state.teamBPoints,
                        color: const Color(0xFFFF9F43),
                        onAddPoints: (points) {
                          cubit.addPoints(team: 'B', points: points);
                        },
                      );

                      if (isWide) {
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: teamA),
                            const SizedBox(width: 18),
                            Expanded(child: teamB),
                          ],
                        );
                      }

                      return Column(
                        children: [teamA, const SizedBox(height: 20), teamB],
                      );
                    },
                  ),

                  const SizedBox(height: 25),

                  // Reset Button
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        _showResetDialog(context, cubit);
                      },
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text(
                        'RESET GAME',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF9F43),
                        foregroundColor: const Color(0xFF101828),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'POINTS COUNTER  •  MADE FOR THE GAME',
                    style: TextStyle(
                      color: Colors.white30,
                      fontSize: 10,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  void _showResetDialog(BuildContext context, CounterCubit cubit) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1C2C46),
          title: const Text(
            'Reset Game?',
            style: TextStyle(color: Colors.white),
          ),
          content: const Text(
            'Are you sure you want to reset both teams scores?',
            style: TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                cubit.resetPoints();
                Navigator.pop(dialogContext);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF9F43),
                foregroundColor: Colors.black,
              ),
              child: const Text('Reset'),
            ),
          ],
        );
      },
    );
  }
}
