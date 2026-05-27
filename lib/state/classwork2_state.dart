import 'package:riverpod_starter/models/classwork2_model.dart';

class Classwork2State {
  final bool isLoading;
  final List<Classwork2Model> students;

  Classwork2State({required this.isLoading, required this.students});

  Classwork2State.initial() : isLoading = false, students = [];

  Classwork2State copyWith({bool? isLoading, List<Classwork2Model>? students}) {
    return Classwork2State(
      isLoading: isLoading ?? this.isLoading,
      students: students ?? this.students,
    );
  }
}

