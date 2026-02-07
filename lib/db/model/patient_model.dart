import 'package:hive_flutter/adapters.dart';
part 'patient_model.g.dart';

@HiveType(typeId: 1)
class PatientModel {

  @HiveField(0)
  int? id;

  @HiveField(1)
  final String name;

  
  @HiveField(2)
  final String age;

  @HiveField(3)
  final String disease;

  PatientModel({
    this.id,
    required this.name,
    required this.age,
    required this.disease,
  });
}