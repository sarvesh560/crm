import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../models/employee_model.dart';

class EmployeeController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// 📦 TextEditingControllers for form fields
  final Map<String, TextEditingController> textControllers = {
    "employeeId": TextEditingController(),
    "firstName": TextEditingController(),
    "lastName": TextEditingController(),
    "fatherName": TextEditingController(),
    "motherName": TextEditingController(),
    "email": TextEditingController(),
    "address": TextEditingController(),
    "contactNumber": TextEditingController(),
    "alternateNumber": TextEditingController(),
    "qualification": TextEditingController(),
    "workExperience": TextEditingController(),
    "designation": TextEditingController(),
    "salary": TextEditingController(),
  };

  /// 📦 RxStrings for dropdown/date fields
  final Map<String, RxString> rxValues = {
    "dob": ''.obs,
    "gender": ''.obs,
    "maritalStatus": ''.obs,
    "joiningDate": ''.obs,
  };

  /// 📷 Image selection
  final Rxn<File> selectedImage = Rxn<File>();

  /// 📄 Employee list
  final RxList<EmployeeModel> employeeList = <EmployeeModel>[].obs;

  /// ⏳ Loading state
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    getAllEmployees();
  }

  /// 📸 Pick image
  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      selectedImage.value = File(picked.path);
    }
  }

  /// ☁️ Upload to Firebase Storage
  Future<String?> uploadImage(File? imageFile, String employeeId) async {
    if (imageFile == null) return null;
    try {
      final ref = FirebaseStorage.instance
          .ref()
          .child("employee_images")
          .child("$employeeId.jpg");
      await ref.putFile(imageFile);
      return await ref.getDownloadURL();
    } catch (e) {
      Get.snackbar("Error", "Image upload failed: $e");
      return null;
    }
  }

  /// ✅ Register employee
  Future<void> registerEmployee(EmployeeModel employee) async {
    try {
      // If image is picked, upload it
      String? imageUrl;
      if (selectedImage.value != null) {
        imageUrl = await uploadImage(selectedImage.value, employee.employeeId);
        employee = employee.copyWith(imageUrl: imageUrl);
      }

      await _firestore
          .collection("employees")
          .doc(employee.employeeId)
          .set(employee.toMap());

      await getAllEmployees();
      clearForm();
      Get.snackbar("✅ Success", "Employee Registered Successfully");
    } catch (e) {
      Get.snackbar("❌ Error", e.toString());
    }
  }

  /// 📥 Fetch all employees
  Future<void> getAllEmployees() async {
    try {
      isLoading.value = true;
      final snapshot = await _firestore.collection("employees").get();
      employeeList.assignAll(
        snapshot.docs.map((doc) => EmployeeModel.fromMap(doc.data())).toList(),
      );
    } catch (e) {
      Get.snackbar("Error", "Failed to load employees: $e");
    } finally {
      isLoading.value = false;
    }
  }

  /// ❌ Delete employee
  Future<void> deleteEmployee(String id) async {
    try {
      await _firestore.collection('employees').doc(id).delete();
      employeeList.removeWhere((e) => e.employeeId == id);
      Get.snackbar("🗑 Deleted", "Employee removed successfully");
    } catch (e) {
      Get.snackbar("Error", "Failed to delete: $e");
    }
  }

  /// 🔄 Update employee
  Future<void> updateEmployee(EmployeeModel employee) async {
    try {
      // If a new image is selected, update it too
      String? imageUrl;
      if (selectedImage.value != null) {
        imageUrl = await uploadImage(selectedImage.value, employee.employeeId);
        employee = employee.copyWith(imageUrl: imageUrl);
      }

      await _firestore
          .collection("employees")
          .doc(employee.employeeId)
          .update(employee.toMap());

      await getAllEmployees();
      Get.snackbar("✅ Updated", "Employee updated successfully");
    } catch (e) {
      Get.snackbar("Error", "Failed to update: $e");
    }
  }

  /// 🧹 Reset form fields
  void clearForm() {
    for (var ctrl in textControllers.values) {
      ctrl.clear();
    }
    for (var rx in rxValues.values) {
      rx.value = '';
    }
    selectedImage.value = null;
  }
}
