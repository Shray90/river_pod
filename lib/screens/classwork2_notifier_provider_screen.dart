import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_starter/models/classwork2_model.dart';
import 'package:riverpod_starter/view_models/classwork2_view_model.dart';

class Classwork2NotifierProviderScreen extends ConsumerStatefulWidget {
  const Classwork2NotifierProviderScreen({super.key});

  @override
  ConsumerState<Classwork2NotifierProviderScreen> createState() =>
      _Classwork2NotifierProviderScreenState();
}

class _Classwork2NotifierProviderScreenState
    extends ConsumerState<Classwork2NotifierProviderScreen> {
  final TextEditingController _fullNameController = TextEditingController();

  String? _selectedGender;
  String? _selectedDepartment;

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final classwork2State = ref.watch(classwork2ViewModelProvider);
    final classwork2VM = ref.read(classwork2ViewModelProvider.notifier);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.deepPurple.shade800,
              Colors.deepPurple.shade400,
              Colors.purple.shade300,
            ],
          ),
        ),
        child: SafeArea(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back,
                            color: Colors.white),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Classwork 2 - Notifier',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: TextFormField(
                    controller: _fullNameController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: 'Full Name',
                      labelStyle: const TextStyle(color: Colors.white70),
                      hintText: 'Enter full name',
                      hintStyle: const TextStyle(color: Colors.white38),
                      filled: true,
                      fillColor: Colors.white.withValues(alpha: 0.15),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: const Icon(Icons.person, color: Colors.white70),
                    ),
                    validator: (value) {
                      final v = value?.trim() ?? '';
                      if (v.isEmpty) return 'Full name is required';
                      return null;
                    },
                  ),
                ),

                const SizedBox(height: 16),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: DropdownButtonFormField<String>(
                    initialValue: _selectedGender,
                    dropdownColor: Colors.deepPurple.shade700,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: 'Gender',
                      labelStyle: const TextStyle(color: Colors.white70),
                      filled: true,
                      fillColor: Colors.white.withValues(alpha: 0.15),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: const Icon(Icons.wc, color: Colors.white70),
                    ),
                    hint: const Text(
                      'Select gender',
                      style: TextStyle(color: Colors.white38),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'Male', child: Text('Male')),
                      DropdownMenuItem(
                          value: 'Female', child: Text('Female')),
                      DropdownMenuItem(value: 'Other', child: Text('Other')),
                    ],
                    onChanged: (value) {
                      setState(() {
                        _selectedGender = value;
                      });
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Gender is required';
                      }
                      return null;
                    },
                  ),
                ),

                const SizedBox(height: 16),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: DropdownButtonFormField<String>(
                    initialValue: _selectedDepartment,
                    dropdownColor: Colors.deepPurple.shade700,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: 'Department',
                      labelStyle: const TextStyle(color: Colors.white70),
                      filled: true,
                      fillColor: Colors.white.withValues(alpha: 0.15),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: const Icon(Icons.business,
                          color: Colors.white70),
                    ),
                    hint: const Text(
                      'Select department',
                      style: TextStyle(color: Colors.white38),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'IT', child: Text('IT')),
                      DropdownMenuItem(value: 'CS', child: Text('CS')),
                      DropdownMenuItem(value: 'EC', child: Text('EC')),
                      DropdownMenuItem(value: 'ME', child: Text('ME')),
                      DropdownMenuItem(value: 'CE', child: Text('CE')),
                    ],
                    onChanged: (value) {
                      setState(() {
                        _selectedDepartment = value;
                      });
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Department is required';
                      }
                      return null;
                    },
                  ),
                ),

                const SizedBox(height: 32),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          final student = Classwork2Model(
                            fullName: _fullNameController.text.trim(),
                            gender: _selectedGender!,
                            department: _selectedDepartment!,
                          );
                          classwork2VM.addStudent(student);
                        }
                      },
                      icon: const Icon(Icons.person_add),
                      label: const Text('Add Student'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                if (classwork2State.isLoading)
                  const Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  )
                else if (classwork2State.students.isEmpty)
                  const Center(
                    child: Text(
                      'No students added',
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                  )
                else
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      itemCount: classwork2State.students.length,
                      itemBuilder: (context, index) {
                        final student = classwork2State.students[index];
                        return Card(
                          color: Colors.white.withValues(alpha: 0.1),
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Text(
                              '${student.fullName} - ${student.gender} - ${student.department}',
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

