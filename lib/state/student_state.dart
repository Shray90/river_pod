import 'package:riverpod_starter/models/student_model.dart';

class StudentState {
  final bool isLoading;
  final List<StudentModel> students;

  StudentState({required this.isLoading, required this.students});

  StudentState.initial(): isLoading = false, students=[];
  
  StudentState copyWith({bool? isLoading, List<StudentModel>? students}){
    return StudentState(
      isLoading: isLoading ?? this.isLoading, // naya xa vane naya leu na vaye puranai leu
      students: students?? this.students,
    );
  }
}