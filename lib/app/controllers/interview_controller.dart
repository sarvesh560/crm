import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class InterviewController extends GetxController {
  final formKey = GlobalKey<FormState>();

  // Input controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final qualificationController = TextEditingController();
  final yearController = TextEditingController();
  final locationController = TextEditingController();
  final jobRoleController = TextEditingController();
  final sourceController = TextEditingController();

  final interviewDate = Rxn<DateTime>();
  final scheduledDate = Rxn<DateTime>();
  final selectedFollowUpDate = ''.obs;
  final selectedImageName = ''.obs;

  final followUpDates = ['1st Sep', '2nd Sep', '3rd Sep'].obs;

  final RxList<Map<String, String>> interviews = <Map<String, String>>[].obs;

  void pickInterviewDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      initialDate: DateTime.now(),
    );
    if (picked != null) interviewDate.value = picked;
  }

  void pickScheduledDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      initialDate: DateTime.now(),
    );
    if (picked != null) scheduledDate.value = picked;
  }

  void pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      selectedImageName.value = pickedFile.name;
    }
  }

  void submitForm() {
    if (formKey.currentState!.validate()) {
      interviews.add({
        "created": DateTime.now().toString().split(' ')[0],
        "name": nameController.text,
        "email": emailController.text,
        "mobile": phoneController.text,
        "qualification": qualificationController.text,
        "yop": yearController.text,
        "location": locationController.text,
        "jobRole": jobRoleController.text,
        "followUps": selectedFollowUpDate.value,
        "scheduledOn": scheduledDate.value?.toString().split(' ')[0] ?? '',
        "source": sourceController.text,
      });

      Get.snackbar("Success", "Interview Registered",
          snackPosition: SnackPosition.BOTTOM);
      clearFields();
    }
  }

  void clearFields() {
    nameController.clear();
    emailController.clear();
    phoneController.clear();
    qualificationController.clear();
    yearController.clear();
    locationController.clear();
    jobRoleController.clear();
    sourceController.clear();
    selectedFollowUpDate.value = '';
    scheduledDate.value = null;
    interviewDate.value = null;
    selectedImageName.value = '';
  }
}
