import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/student_controller.dart';

class RegisterStudentScreen extends StatelessWidget {
  RegisterStudentScreen({super.key});

  final controller = Get.put(RegisterStudentController());

  final List<Map<String, dynamic>> formFields = [
    {"type": "text", "label": "Student ID", "controllerKey": "studentIdController"},
    {"type": "text", "label": "First Name", "controllerKey": "firstNameController"},
    {"type": "text", "label": "Last Name", "controllerKey": "lastNameController"},
    {"type": "text", "label": "Father Name", "controllerKey": "fatherNameController"},
    {"type": "text", "label": "Mother Name", "controllerKey": "motherNameController"},
    {"type": "date", "label": "DOB", "rxKey": "dob"},
    {"type": "text", "label": "Email", "controllerKey": "emailController"},
    {"type": "text", "label": "Address", "controllerKey": "addressController"},
    {"type": "text", "label": "Contact No.", "controllerKey": "contactNumberController"},
    {"type": "text", "label": "Alternate No.", "controllerKey": "altNumberController"},
    {"type": "dropdown", "label": "Gender", "items": ["Male", "Female", "Others"], "rxKey": "gender"},
    {"type": "dropdown", "label": "Marital Status", "items": ["Single", "Married"], "rxKey": "maritalStatus"},
    {"type": "text", "label": "Qualification", "controllerKey": "qualificationController"},
    {"type": "text", "label": "Work Experience", "controllerKey": "workExperienceController"},
    {"type": "dropdown", "label": "Course", "items": ["Flutter", "React", "Python"], "rxKey": "course"},
    {"type": "text", "label": "Total Amount", "controllerKey": "totalAmountController"},
    {"type": "text", "label": "Remaining Amount", "controllerKey": "remainingAmountController"},
    {"type": "dropdown", "label": "Mentor", "items": ["John", "Lisa", "Amit"], "rxKey": "mentor"},
    {"type": "date", "label": "Date of Joining", "rxKey": "dateOfJoining"},
    {"type": "dropdown", "label": "Status", "items": ["Active", "Pending", "Hold"], "rxKey": "status"},
    {"type": "file", "label": "Student Image", "rxKey": "studentImage"},
    {"type": "text", "label": "Remarks", "controllerKey": "remarksController"},
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(title: const Text("Register Student")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              ..._buildFormFields(width),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: controller.submitForm,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                  backgroundColor: Colors.blue,
                ),
                child: const Text("Submit", style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        );
      }),
    );
  }

  List<Widget> _buildFormFields(double width) {
    List<Widget> widgets = [];

    // Group fields in pairs for row layout where possible
    for (int i = 0; i < formFields.length; i += 2) {
      final first = formFields[i];
      Widget firstField = _buildField(first, width);

      Widget? secondField;
      if (i + 1 < formFields.length) {
        final second = formFields[i + 1];
        secondField = _buildField(second, width);
      }

      widgets.add(
        Row(
          children: [
            Expanded(child: firstField),
            if (secondField != null) Expanded(child: secondField) else Expanded(child: Container()),
          ],
        ),
      );
      widgets.add(const SizedBox(height: 12));
    }

    return widgets;
  }

  Widget _buildField(Map<String, dynamic> field, double width) {
    switch (field["type"]) {
      case "text":
        return buildTextField(field["label"], field["controllerKey"]);
      case "dropdown":
        return buildDropdown(field["label"], List<String>.from(field["items"]), field["rxKey"]);
      case "date":
        return buildDatePicker(field["label"], field["rxKey"]);
      case "file":
        return buildFilePicker(field["label"], field["rxKey"]);
      default:
        return const SizedBox.shrink();
    }
  }

  Widget buildTextField(String label, String controllerKey) {
    final TextEditingController fieldController = controller.getControllerByKey(controllerKey);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: TextField(
        controller: fieldController,
        decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
      ),
    );
  }

  Widget buildDropdown(String label, List<String> items, String rxKey) {
    final RxString rx = controller.getRxStringByKey(rxKey);
    return Obx(() => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
        value: rx.value.isEmpty ? null : rx.value,
        items: items.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
        onChanged: (val) => rx.value = val ?? '',
      ),
    ));
  }

  Widget buildDatePicker(String label, String rxKey) {
    final RxString rx = controller.getRxStringByKey(rxKey);
    return Obx(() => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: InkWell(
        onTap: () async {
          final picked = await showDatePicker(
            context: Get.context!,
            firstDate: DateTime(1970),
            lastDate: DateTime(2100),
            initialDate: DateTime.now(),
          );
          if (picked != null) {
            rx.value = "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
          }
        },
        child: InputDecorator(
          decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
          child: Text(rx.value.isEmpty ? "Select Date" : rx.value),
        ),
      ),
    ));
  }

  Widget buildFilePicker(String label, String rxKey) {
    final RxnString rx = controller.getRxnStringByKey(rxKey);
    return Obx(() => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          OutlinedButton(
            onPressed: () => controller.pickImage(rxKey),
            child: Text(rx.value ?? "Choose File"),
          ),
          if (rx.value != null && rx.value!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text("Selected: ${rx.value!}", style: const TextStyle(fontSize: 12)),
            )
        ],
      ),
    ));
  }
}
