import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../model/patient_model.dart';

class PatientController extends GetxController {
  final RxList<PatientModel> patientList = <PatientModel>[].obs;
  final RxBool isLoading = false.obs;

  late Box<PatientModel> patientBox;

  @override
  void onInit() {
    super.onInit();
    patientBox = Hive.box<PatientModel>('patient_db');
    getAllPatients();
  }

  Future<void> addPatient(PatientModel patient) async {
    isLoading.value = true;

    await Future.delayed(const Duration(seconds: 1));

    final id = await patientBox.add(patient);
    patient.id = id;
    await patientBox.put(id, patient);

    getAllPatients();
    isLoading.value = false;
  }

  void getAllPatients() {
    patientList.assignAll(patientBox.values.toList());
  }

  Future<void> deletePatient(int id) async {
    await patientBox.delete(id);
    getAllPatients();
  }

  Future<void> updatePatient(int id, PatientModel patient) async {
    await patientBox.put(id, patient);
    getAllPatients();
  }

  void searchPatient(String query) {
    if (query.isEmpty) {
      getAllPatients();
    } else {
      patientList.assignAll(
        patientBox.values.where(
          (p) => p.name.toLowerCase().contains(query.toLowerCase()),
        ),
      );
    }
  }

  
}
