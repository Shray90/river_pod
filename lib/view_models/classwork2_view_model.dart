import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_starter/models/classwork2_model.dart';
import 'package:riverpod_starter/state/classwork2_state.dart';

final classwork2ViewModelProvider =
    NotifierProvider<Classwork2ViewModel, Classwork2State>(
  () => Classwork2ViewModel(),
);

class Classwork2ViewModel extends Notifier<Classwork2State> {
  @override
  Classwork2State build() {
    return Classwork2State.initial();
  }

  Future<void> addStudent(Classwork2Model student) async {
    state = state.copyWith(isLoading: true);
    await Future.delayed(const Duration(seconds: 2));

    final updatedStudents = [...state.students, student];
    state = state.copyWith(isLoading: false, students: updatedStudents);
  }

  Future<void> loadStudents() async {
    state = state.copyWith(isLoading: true);
    await Future.delayed(const Duration(seconds: 2));
    state = state.copyWith(isLoading: false);
  }

  Future<void> clearStudents() async {
    state = state.copyWith(isLoading: true);
    await Future.delayed(const Duration(seconds: 2));
    state = state.copyWith(isLoading: false, students: []);
  }
}

