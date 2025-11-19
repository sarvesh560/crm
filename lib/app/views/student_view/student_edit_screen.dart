import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/student_controller.dart';
import '../../core/extensions.dart';
import '../../models/student_model.dart';

class EditStudentScreen extends StatelessWidget {
  final StudentModel student;
  final RegisterStudentController controller = Get.find();

  EditStudentScreen({super.key, required this.student}) {
    _initFields();
  }

  final _formKey = GlobalKey<FormState>();

  void _initFields() {
    controller.textControllers["studentIdController"]!.text = student.studentId;
    controller.textControllers["firstNameController"]!.text = student.firstName;
    controller.textControllers["lastNameController"]!.text = student.lastName;
    controller.textControllers["fatherNameController"]!.text = student.fatherName;
    controller.textControllers["motherNameController"]!.text = student.motherName;
    controller.textControllers["emailController"]!.text = student.email;
    controller.textControllers["addressController"]!.text = student.address;
    controller.textControllers["contactNumberController"]!.text = student.contactNumber;
    controller.textControllers["altNumberController"]!.text = student.altNumber;
    controller.textControllers["qualificationController"]!.text = student.qualification;
    controller.textControllers["workExperienceController"]!.text = student.workExperience;
    controller.textControllers["totalAmountController"]!.text = student.totalAmount;
    controller.textControllers["remainingAmountController"]!.text = student.remainingAmount;
    controller.textControllers["remarksController"]!.text = student.remarks;

    controller.rxValues["dob"]!.value = student.dob;
    controller.rxValues["gender"]!.value = student.gender;
    controller.rxValues["maritalStatus"]!.value = student.maritalStatus;
    controller.rxValues["course"]!.value = student.course;
    controller.rxValues["mentor"]!.value = student.mentor;
    controller.rxValues["dateOfJoining"]!.value = student.dateOfJoining;
    controller.rxValues["status"]!.value = student.status;
  }

  @override
  Widget build(BuildContext context) {
    // ✅ initialize helper
    ScreenUtilHelper.init(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Edit Student",
          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(18)),
        ),
      ),
      body: Obx(() => controller.isLoading.value
          ? const Center(child: CircularProgressIndicator())
          : Padding(
        padding: EdgeInsets.all(ScreenUtilHelper.width(16)),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildTextField("First Name", "firstNameController"),
              _buildTextField("Last Name", "lastNameController"),
              _buildTextField("Email", "emailController"),
              _buildTextField("Contact Number", "contactNumberController"),
              _buildTextField("Course", "course",
                  isDropdown: true,
                  items: ["Flutter", "React", "Python"]),
              _buildTextField("Status", "status",
                  isDropdown: true,
                  items: ["Active", "Pending", "Hold"]),
              _buildTextField("Mentor", "mentor",
                  isDropdown: true, items: ["John", "Lisa", "Amit"]),
              _buildTextField("Remarks", "remarksController"),
              SizedBox(height: ScreenUtilHelper.height(20)),
              SizedBox(
                width: double.infinity,
                height: ScreenUtilHelper.height(48),
                child: ElevatedButton(
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      final updatedStudent = StudentModel(
                        studentId: student.studentId,
                        firstName: controller.textControllers["firstNameController"]!.text,
                        lastName: controller.textControllers["lastNameController"]!.text,
                        fatherName: controller.textControllers["fatherNameController"]!.text,
                        motherName: controller.textControllers["motherNameController"]!.text,
                        dob: controller.rxValues["dob"]!.value,
                        email: controller.textControllers["emailController"]!.text,
                        address: controller.textControllers["addressController"]!.text,
                        contactNumber: controller.textControllers["contactNumberController"]!.text,
                        altNumber: controller.textControllers["altNumberController"]!.text,
                        gender: controller.rxValues["gender"]!.value,
                        maritalStatus: controller.rxValues["maritalStatus"]!.value,
                        qualification: controller.textControllers["qualificationController"]!.text,
                        workExperience: controller.textControllers["workExperienceController"]!.text,
                        course: controller.rxValues["course"]!.value,
                        totalAmount: controller.textControllers["totalAmountController"]!.text,
                        remainingAmount: controller.textControllers["remainingAmountController"]!.text,
                        mentor: controller.rxValues["mentor"]!.value,
                        dateOfJoining: controller.rxValues["dateOfJoining"]!.value,
                        status: controller.rxValues["status"]!.value,
                        imageUrl: student.imageUrl,
                        remarks: controller.textControllers["remarksController"]!.text,
                      );

                      await controller.updateStudent(updatedStudent);
                      Get.back();
                    }
                  },
                  child: Text(
                    "Update Student",
                    style: TextStyle(fontSize: ScreenUtilHelper.fontSize(16)),
                  ),
                ),
              )
            ],
          ),
        ),
      )),
    );
  }

  Widget _buildTextField(String label, String key,
      {bool isDropdown = false, List<String> items = const []}) {
    if (isDropdown) {
      final rx = controller.getRxStringByKey(key);
      return Padding(
        padding: EdgeInsets.symmetric(vertical: ScreenUtilHelper.height(8)),
        child: DropdownButtonFormField<String>(
          decoration: InputDecoration(
            labelText: label,
            labelStyle: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
            border: const OutlineInputBorder(),
          ),
          value: rx.value.isEmpty ? null : rx.value,
          items: items
              .map((item) => DropdownMenuItem(
            value: item,
            child: Text(item, style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14))),
          ))
              .toList(),
          onChanged: (val) => rx.value = val ?? '',
        ),
      );
    } else {
      final ctrl = controller.getControllerByKey(key);
      return Padding(
        padding: EdgeInsets.symmetric(vertical: ScreenUtilHelper.height(8)),
        child: TextFormField(
          controller: ctrl,
          decoration: InputDecoration(
            labelText: label,
            labelStyle: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
            border: const OutlineInputBorder(),
          ),
          validator: (value) =>
          value == null || value.isEmpty ? "Required" : null,
        ),
      );
    }
  }
}
