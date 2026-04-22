import 'package:flutter_bloc/flutter_bloc.dart';

import 'tip_state.dart';

class TipCubit extends Cubit<TipState> {
  TipCubit() : super(const TipState());

  void setBillTotal(String value) {
    final parsed = double.tryParse(value) ?? 0.0;
    emit(state.copyWith(billTotal: parsed));
  }

  void setTipPercentage(double value) {
    emit(state.copyWith(tipPercentage: value));
  }

  void increment() {
    emit(state.copyWith(personCount: state.personCount + 1));
  }

  void decrement() {
    if (state.personCount > 1) {
      emit(state.copyWith(personCount: state.personCount - 1));
    }
  }
}
