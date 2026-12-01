
import 'package:flutter/material.dart';

class Subject {
  String _SubjectName;
  int _DaysUntilExam;

  final List<String> _Difficulty = ["Easy", "Medium", "Hard"];
  String? _selectDifficulty;

  final List<String> _Confidence = ["Weak", "Intermediate", "High"];
  String? _selectedConfidence;
  String? _selectedDifficulty;

  double _CalculatedHours;

  Subject(this._SubjectName, this._DaysUntilExam, this._CalculatedHours);

  // getters and setters
  String get SubjectName => _SubjectName;
  int get DaysUntilExam => _DaysUntilExam;

  List<String> get Confidence => _Confidence;
  List<String> get Difficulty => _Difficulty;

  String? get selectedConfidence => _selectedConfidence;
  String? get selectedDifficulty => _selectedDifficulty;

  double get CalculatedHours => _CalculatedHours;

  set SubjectName(String e) => _SubjectName = e;
  set DaysUntilExam(int e) => _DaysUntilExam = e;

  set selectedConfidence(String? value) {
    _selectedConfidence = value;
  }

  set selectedDifficulty(String? value) {
    _selectedDifficulty = value;
  }

  @override
  String toString() {
    return " $SubjectName            $CalculatedHours h today.exam in $DaysUntilExam d ";
  }
}
