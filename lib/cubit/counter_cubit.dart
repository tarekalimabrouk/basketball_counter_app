import 'package:basketball_counter_app/cubit/counter_stste.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterCubit extends Cubit<CounterStste> {
  CounterCubit() : super(CounterAStste());
  int teamAPoints = 0;
  int teamBPoints = 0;

  void teamIncrement({required int buttonNumber, required String team}) {
    if (team == 'A') {
      teamAPoints += buttonNumber;
      emit(CounterAStste());
    } else {
      teamBPoints += buttonNumber;
      emit(CounterBStste());
    }
  }
}
