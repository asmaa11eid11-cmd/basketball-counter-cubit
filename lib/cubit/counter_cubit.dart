import 'package:flutter_bloc/flutter_bloc.dart';
import 'counter_state.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(const CounterState());

  void addPoints({
    required String team,
    required int points,
  }) {
    if (team == 'A') {
      emit(
        state.copyWith(
          teamAPoints: state.teamAPoints + points,
        ),
      );
    } else if (team == 'B') {
      emit(
        state.copyWith(
          teamBPoints: state.teamBPoints + points,
        ),
      );
    }
  }

  void resetPoints() {
    emit(const CounterState());
  }
}