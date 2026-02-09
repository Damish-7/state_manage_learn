import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:state_manage_learn/db/controller/patient_controller.dart';
import 'package:state_manage_learn/db/model/patient_model.dart';

class AddPatientWidget extends StatelessWidget {
  AddPatientWidget({super.key});

  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final diseaseController = TextEditingController();
  final phoneController = TextEditingController();

  final PatientController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        children: [

          TextField(controller: nameController, decoration: const InputDecoration(labelText: "Name")),
          const SizedBox(height: 8),
          TextField(controller: ageController, decoration: const InputDecoration(labelText: "Age")),
          const SizedBox(height: 8),
          TextField(controller: diseaseController, decoration: const InputDecoration(labelText: "Disease")),
          const SizedBox(height: 12),
          TextField(controller: phoneController, decoration: const InputDecoration(labelText: "Phone nummber")),
          const SizedBox(height: 12),

          Obx(() => ElevatedButton(
            onPressed: controller.isLoading.value
                ? null
                : () {
                    controller.addPatient(
                      PatientModel(
                        name: nameController.text.trim(),
                        age: ageController.text.trim(),
                        disease: diseaseController.text.trim(),
                        phone: phoneController.text.trim(),
                      ),
                    );
                    nameController.clear();
                    ageController.clear();
                    diseaseController.clear();
                    phoneController.clear();
                  },
            child: controller.isLoading.value
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text("Add Patient"),
          )),
        ],
      ),
    );

    
  }
}
