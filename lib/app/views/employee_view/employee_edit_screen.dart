import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/employee_controller.dart';
import '../../core/extensions.dart';
import '../../models/employee_model.dart';

class EditEmployeeScreen extends StatelessWidget {
  final EmployeeModel employee;
  final EmployeeController controller = Get.find<EmployeeController>();

  EditEmployeeScreen({super.key, required this.employee});

  final _formKey = GlobalKey<FormState>();
  late final TextEditingController fname = TextEditingController(text: employee.firstName);
  late final TextEditingController lname = TextEditingController(text: employee.lastName);
  late final TextEditingController email = TextEditingController(text: employee.email);
  late final TextEditingController designation = TextEditingController(text: employee.designation ?? '');
  late final TextEditingController salary = TextEditingController(text: employee.salary ?? '');

  final gender = ''.obs;
  final maritalStatus = ''.obs;

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context); // Initialize ScreenUtilHelper here

    gender.value = employee.gender;
    maritalStatus.value = employee.maritalStatus;

    return Scaffold(
      appBar: AppBar(title: const Text("Edit Employee")),
      body: Padding(
        padding: EdgeInsets.all(ScreenUtilHelper.scaleAll(16)),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Obx(() => GestureDetector(
                onTap: controller.pickImage,
                child: CircleAvatar(
                  radius: ScreenUtilHelper.radius(50),
                  backgroundImage: controller.selectedImage.value != null
                      ? FileImage(controller.selectedImage.value!)
                      : (employee.imageUrl.isNotEmpty
                      ? NetworkImage(employee.imageUrl) as ImageProvider
                      : null),
                  child: controller.selectedImage.value == null && employee.imageUrl.isEmpty
                      ? Icon(Icons.camera_alt, size: ScreenUtilHelper.scaleAll(30))
                      : null,
                ),
              )),
              SizedBox(height: ScreenUtilHelper.height(16)),
              _buildField("First Name", fname),
              _buildField("Last Name", lname),
              _buildField("Email", email),
              _buildField("Designation", designation),
              _buildField("Salary", salary),
              _buildRadio("Gender", ["Male", "Female", "Others"], gender),
              _buildRadio("Marital Status", ["Single", "Married"], maritalStatus),
              SizedBox(height: ScreenUtilHelper.height(20)),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    String? imageUrl = employee.imageUrl;

                    if (controller.selectedImage.value != null) {
                      imageUrl = await controller.uploadImage(
                        controller.selectedImage.value!,
                        employee.employeeId,
                      );
                    }

                    final updated = employee.copyWith(
                      firstName: fname.text,
                      lastName: lname.text,
                      email: email.text,
                      designation: designation.text,
                      salary: salary.text,
                      gender: gender.value,
                      maritalStatus: maritalStatus.value,
                      imageUrl: imageUrl,
                    );

                    await controller.updateEmployee(updated);
                    Get.back(); // Go back to list screen
                  }
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: ScreenUtilHelper.width(32),
                    vertical: ScreenUtilHelper.height(14),
                  ),
                ),
                child: Text(
                  "Update",
                  style: TextStyle(fontSize: ScreenUtilHelper.fontSize(16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(String label, TextEditingController ctrl) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ScreenUtilHelper.height(8)),
      child: TextFormField(
        controller: ctrl,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
      ),
    );
  }

  Widget _buildRadio(String label, List<String> options, RxString selected) {
    return Obx(() => Padding(
      padding: EdgeInsets.symmetric(vertical: ScreenUtilHelper.height(8)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontWeight: FontWeight.bold, fontSize: ScreenUtilHelper.fontSize(14))),
          Wrap(
            spacing: ScreenUtilHelper.width(12),
            children: options.map((option) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Radio<String>(
                    value: option,
                    groupValue: selected.value,
                    onChanged: (value) => selected.value = value ?? '',
                  ),
                  Text(option, style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14))),
                ],
              );
            }).toList(),
          )
        ],
      ),
    ));
  }
}
