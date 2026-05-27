import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_starter/models/student_model.dart';
import 'package:riverpod_starter/state/student_state.dart';

final studentViewModelProvider =
    NotifierProvider<StudentViewModel, StudentState>(() => StudentViewModel());

class StudentViewModel extends Notifier<StudentState> {
  @override
  StudentState build() {
    return StudentState.initial();
  }

  Future<void> addStudent(StudentModel student) async {
    state = state.copyWith(isLoading: true);
    await Future.delayed(const Duration(seconds: 2));
    final updatedStudents = [...state.students, student];
    state = state.copyWith(isLoading: false, students: updatedStudents);
  }

  Future<void>loadStudents() async{
    state=state.copyWith(isLoading: true);
    await Future.delayed(const Duration(seconds:2));
    state= state.copyWith(isLoading: false);
  }
   Future<void>clearStudents() async{
    state=state.copyWith(isLoading: true);
    await Future.delayed(const Duration(seconds:2));
    state= state.copyWith(isLoading: false, students: []);

}
}