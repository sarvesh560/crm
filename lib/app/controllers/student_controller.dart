import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../models/student_model.dart';

class RegisterStudentController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// 🔠 TextEditingControllers for form fields
  final Map<String, TextEditingController> textControllers = {
    "studentIdController": TextEditingController(),
    "firstNameController": TextEditingController(),
    "lastNameController": TextEditingController(),
    "fatherNameController": TextEditingController(),
    "motherNameController": TextEditingController(),
    "emailController": TextEditingController(),
    "addressController": TextEditingController(),
    "contactNumberController": TextEditingController(),
    "altNumberController": TextEditingController(),
    "qualificationController": TextEditingController(),
    "workExperienceController": TextEditingController(),
    "totalAmountController": TextEditingController(),
    "remainingAmountController": TextEditingController(),
    "remarksController": TextEditingController(),
  };

  /// 🧠 Reactive string values (e.g. dropdowns, dates)
  final Map<String, RxString> rxValues = {
    "dob": ''.obs,
    "gender": ''.obs,
    "maritalStatus": ''.obs,
    "course": ''.obs,
    "mentor": ''.obs,
    "dateOfJoining": ''.obs,
    "status": ''.obs,
  };

  /// 🖼️ Image file paths (e.g. student photo)
  final Map<String, RxnString> filePaths = {
    "studentImage": RxnString(),
  };

  /// 🗃️ Students list and loading indicator
  final RxList<StudentModel> students = <StudentModel>[].obs;
  final RxBool isLoading = false.obs;

  /// 📍Current student ID state (used in StudentIdView)
  var studentId = 'KIT-10001'.obs;

  /// 💬 Getters
  TextEditingController getControllerByKey(String key) => textControllers[key]!;
  RxString getRxStringByKey(String key) => rxValues[key]!;
  RxnString getRxnStringByKey(String key) => filePaths[key]!;

  /// 🖼️ Pick image using image_picker
  Future<void> pickImage(String rxKey) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      filePaths[rxKey]?.value = picked.path;
    }
  }

  /// 🔼 Upload image to Firebase Storage
  Future<String> uploadImage(String path, String studentId) async {
    final ref = FirebaseStorage.instance
        .ref()
        .child("student_images")
        .child("$studentId.jpg");
    await ref.putFile(File(path));
    return await ref.getDownloadURL();
  }

  /// ✅ Set Student ID from UI
  void setStudentId(String newId) {
    studentId.value = newId;
    textControllers["studentIdController"]?.text = newId;
    Get.snackbar("Success", "Student ID set to $newId");
  }

  /// 📤 Register student to Firestore
  Future<void> submitForm() async {
    final studentId = textControllers["studentIdController"]?.text ?? '';
    if (studentId.isEmpty) {
      Get.snackbar("Error", "Student ID is required");
      return;
    }

    try {
      isLoading.value = true;

      // Upload image
      String imageUrl = '';
      final imagePath = filePaths["studentImage"]?.value;
      if (imagePath != null && imagePath.isNotEmpty) {
        imageUrl = await uploadImage(imagePath, studentId);
      }

      // Build model
      final student = StudentModel(
        studentId: studentId,
        firstName: textControllers["firstNameController"]!.text,
        lastName: textControllers["lastNameController"]!.text,
        fatherName: textControllers["fatherNameController"]!.text,
        motherName: textControllers["motherNameController"]!.text,
        dob: rxValues["dob"]!.value,
        email: textControllers["emailController"]!.text,
        address: textControllers["addressController"]!.text,
        contactNumber: textControllers["contactNumberController"]!.text,
        altNumber: textControllers["altNumberController"]!.text,
        gender: rxValues["gender"]!.value,
        maritalStatus: rxValues["maritalStatus"]!.value,
        qualification: textControllers["qualificationController"]!.text,
        workExperience: textControllers["workExperienceController"]!.text,
        course: rxValues["course"]!.value,
        totalAmount: textControllers["totalAmountController"]!.text,
        remainingAmount: textControllers["remainingAmountController"]!.text,
        mentor: rxValues["mentor"]!.value,
        dateOfJoining: rxValues["dateOfJoining"]!.value,
        status: rxValues["status"]!.value,
        imageUrl: imageUrl,
        remarks: textControllers["remarksController"]!.text,
      );

      // Store in Firestore
      await _firestore.collection("students").doc(studentId).set(student.toMap());
      Get.snackbar("Success", "Student registered successfully");

      // Refresh list
      await fetchAllStudents();
    } catch (e) {
      Get.snackbar("Error", "Failed to register: $e");
    } finally {
      isLoading.value = false;
    }
  }

  /// 🔁 Fetch all students
  Future<void> fetchAllStudents() async {
    try {
      isLoading.value = true;
      final snapshot = await _firestore.collection('students').get();
      students.value = snapshot.docs.map((e) => StudentModel.fromMap(e.data())).toList();
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch students: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteStudent(String id) async {
    try {
      await _firestore.collection('students').doc(id).delete();
      students.removeWhere((s) => s.studentId == id);
      Get.snackbar("Deleted", "Student deleted successfully");
    } catch (e) {
      Get.snackbar("Error", "Failed to delete: $e");
    }
  }

  /// 🔄 Update student
  Future<void> updateStudent(StudentModel student) async {
    try {
      await _firestore.collection('students').doc(student.studentId).update(student.toMap());
      await fetchAllStudents();
      Get.snackbar("Updated", "Student updated successfully");
    } catch (e) {
      Get.snackbar("Error", "Failed to update: $e");
    }
  }
}
