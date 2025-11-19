import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/employee_controller.dart';
import '../../core/extensions.dart';
import '../../models/employee_model.dart';

class EmployeeRegisterScreen extends StatefulWidget {
  const EmployeeRegisterScreen({super.key});

  @override
  State<EmployeeRegisterScreen> createState() => _EmployeeRegisterScreenState();
}

class _EmployeeRegisterScreenState extends State<EmployeeRegisterScreen> {
  final EmployeeController controller = Get.put(EmployeeController());
  final _formKey = GlobalKey<FormState>();

  /// 🔹 Dropdown options
  final List<String> genders = ["Male", "Female", "Other"];
  final List<String> maritalStatuses = ["Single", "Married"];

  /// 🏗️ Input builder (for text fields)
  Widget _buildTextField(String label, TextEditingController ctrl,
      {TextInputType type = TextInputType.text}) {
    return SizedBox(
      width: MediaQuery.of(context).size.width / 2 - 24,
      child: Padding(
        padding: EdgeInsets.all(ScreenUtilHelper.width(8)),
        child: TextFormField(
          controller: ctrl,
          keyboardType: type,
          validator: (val) => val == null || val.isEmpty ? "Required" : null,
          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
          decoration: InputDecoration(
            labelText: label,
            border: const OutlineInputBorder(),
          ),
        ),
      ),
    );
  }

  /// 🏗️ Dropdown builder
  Widget _buildDropdown(String label, RxString rx, List<String> items) {
    return SizedBox(
      width: MediaQuery.of(context).size.width / 2 - 24,
      child: Padding(
        padding: EdgeInsets.all(ScreenUtilHelper.width(8)),
        child: Obx(() => DropdownButtonFormField<String>(
          value: rx.value.isEmpty ? null : rx.value,
          items: items
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: (val) => rx.value = val ?? "",
          validator: (val) => val == null || val.isEmpty ? "Required" : null,
          decoration: InputDecoration(
            labelText: label,
            border: const OutlineInputBorder(),
          ),
        )),
      ),
    );
  }

  /// 🏗️ Date Picker with RxString
  Widget _buildDatePicker(String label, RxString rx) {
    return SizedBox(
      width: MediaQuery.of(context).size.width / 2 - 24,
      child: Padding(
        padding: EdgeInsets.all(ScreenUtilHelper.width(8)),
        child: Obx(() => TextFormField(
          readOnly: true,
          controller: TextEditingController(text: rx.value),
          validator: (val) => val == null || val.isEmpty ? "Required" : null,
          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
          onTap: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime(1960),
              lastDate: DateTime(2100),
            );
            if (picked != null) {
              final formatted =
                  "${picked.day.toString().padLeft(2, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.year}";
              rx.value = formatted;
            }
          },
          decoration: InputDecoration(
            labelText: label,
            suffixIcon: Icon(Icons.calendar_today,
                size: ScreenUtilHelper.fontSize(18)),
            border: const OutlineInputBorder(),
          ),
        )),
      ),
    );
  }

  /// 📌 Register button
  Widget _buildRegisterButton() {
    return Padding(
      padding: EdgeInsets.all(ScreenUtilHelper.width(12)),
      child: ElevatedButton(
        onPressed: () async {
          if (_formKey.currentState!.validate()) {
            final emp = EmployeeModel(
              employeeId: controller.textControllers["employeeId"]!.text,
              firstName: controller.textControllers["firstName"]!.text,
              lastName: controller.textControllers["lastName"]!.text,
              fatherName: controller.textControllers["fatherName"]!.text,
              motherName: controller.textControllers["motherName"]!.text,
              email: controller.textControllers["email"]!.text,
              address: controller.textControllers["address"]!.text,
              contactNumber: controller.textControllers["contactNumber"]!.text,
              alternateNumber:
              controller.textControllers["alternateNumber"]!.text,
              qualification: controller.textControllers["qualification"]!.text,
              workExperience:
              controller.textControllers["workExperience"]!.text,
              designation: controller.textControllers["designation"]!.text,
              salary: controller.textControllers["salary"]!.text,
              dob: controller.rxValues["dob"]!.value,
              gender: controller.rxValues["gender"]!.value,
              maritalStatus: controller.rxValues["maritalStatus"]!.value,
              joiningDate: controller.rxValues["joiningDate"]!.value,
              imageUrl: "",
            );

            await controller.registerEmployee(emp);
            controller.clearForm();
          }
        },
        child: Text("Register Employee",
            style: TextStyle(fontSize: ScreenUtilHelper.fontSize(16))),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Register Employee")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Form(
            key: _formKey,
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildTextField(
                    "Employee ID", controller.textControllers["employeeId"]!),
                _buildTextField(
                    "First Name", controller.textControllers["firstName"]!),
                _buildTextField(
                    "Last Name", controller.textControllers["lastName"]!),
                _buildTextField(
                    "Father Name", controller.textControllers["fatherName"]!),
                _buildTextField(
                    "Mother Name", controller.textControllers["motherName"]!),
                _buildTextField("Email", controller.textControllers["email"]!,
                    type: TextInputType.emailAddress),
                _buildTextField(
                    "Address", controller.textControllers["address"]!),
                _buildTextField("Contact Number",
                    controller.textControllers["contactNumber"]!,
                    type: TextInputType.phone),
                _buildTextField("Alternate Number",
                    controller.textControllers["alternateNumber"]!,
                    type: TextInputType.phone),
                _buildTextField(
                    "Qualification", controller.textControllers["qualification"]!),
                _buildTextField("Work Experience",
                    controller.textControllers["workExperience"]!),
                _buildTextField(
                    "Designation", controller.textControllers["designation"]!),
                _buildTextField("Salary", controller.textControllers["salary"]!,
                    type: TextInputType.number),
                _buildDatePicker("Date of Birth", controller.rxValues["dob"]!),
                _buildDatePicker(
                    "Joining Date", controller.rxValues["joiningDate"]!),
                _buildDropdown("Gender", controller.rxValues["gender"]!, genders),
                _buildDropdown("Marital Status",
                    controller.rxValues["maritalStatus"]!, maritalStatuses),
                SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: _buildRegisterButton()),
              ],
            ),
          ),
        );
      }),
    );
  }
}
