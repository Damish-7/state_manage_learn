import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:state_manage_learn/db/controller/patient_controller.dart';
import 'package:state_manage_learn/screens/widgets/add_patient_widget.dart';
import 'package:state_manage_learn/screens/widgets/patient_list_widget.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final PatientController controller = Get.put(PatientController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Patient Manager")),
      body: Column(
        children: [
          AddPatientWidget(),
          Expanded(child: PatientListWidget()),
        ],
      ),
    );
  }
}
