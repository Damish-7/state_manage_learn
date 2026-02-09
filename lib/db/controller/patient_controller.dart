import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../model/patient_model.dart';

class PatientController extends GetxController {
  final RxList<PatientModel> patientList = <PatientModel>[].obs;
  final RxBool isLoading = false.obs;
  RxString searchQuery = ''.obs;


  late Box<PatientModel> patientBox;

  @override
  void onInit() {
    super.onInit();
    patientBox = Hive.box<PatientModel>('patient_db_v2');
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

  List<PatientModel> get filteredPatients {
  if (searchQuery.value.isEmpty) {
    return patientList;
  } else {
    return patientList.where((patient) {
      return patient.name
          .toLowerCase()
          .contains(searchQuery.value.toLowerCase()) ||
          patient.disease
              .toLowerCase()
              .contains(searchQuery.value.toLowerCase()) ||
              patient.age
                  .toLowerCase()
                  .contains(searchQuery.value.toLowerCase());
    }).toList();
  }
}

  

}
