import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:state_manage_learn/db/controller/patient_controller.dart';
import 'package:state_manage_learn/db/model/patient_model.dart';

class PatientListWidget extends StatelessWidget {
  PatientListWidget({super.key});

  final PatientController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.patientList.isEmpty) {
        return const Center(child: Text('No patients found'));
      }

      return ListView.builder(
        itemCount: controller.patientList.length,
        itemBuilder: (_, index) {
          final patient = controller.patientList[index];

          return ListTile(
            title: Text(patient.name),
            subtitle: Text('${patient.age} - ${patient.disease}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () {
                    _editPatient(context, patient); // ✅ NOW VALID
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => controller.deletePatient(patient.id!),
                ),
              ],
            ),
          );
        },
      );
    });
  }

  // 👇 MUST BE INSIDE THE CLASS
  void _editPatient(BuildContext context, PatientModel patient) {
    final nameController = TextEditingController(text: patient.name);
    final ageController = TextEditingController(text: patient.age);
    final diseaseController =
        TextEditingController(text: patient.disease);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Edit Patient'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameController),
            TextField(controller: ageController),
            TextField(controller: diseaseController),
          ],
        ),
        actions: [
          TextButton(
            onPressed: Get.back,
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              controller.updatePatient(
                patient.id!,
                PatientModel(
                  id: patient.id,
                  name: nameController.text.trim(),
                  age: ageController.text.trim(),
                  disease: diseaseController.text.trim(),
                ),
              );
              Get.back();
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }
}
