import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';

class AdminController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  RxList<Map<String, dynamic>> employeeList = <Map<String, dynamic>>[].obs;

  final TextEditingController dojController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController commentsController = TextEditingController();

  final RxString selectedStaff = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchAllEmployees();
    checkAndCreateDefaultAdmin();
  }

  Future<void> fetchAllEmployees() async {
    final snapshot = await _firestore.collection('employees').get();
    employeeList.value = snapshot.docs.map((doc) => doc.data()).toList();
  }

  Future<void> checkAndCreateDefaultAdmin() async {
    final snapshot = await _firestore.collection('admins').get();

    if (snapshot.docs.isEmpty) {
      final defaultAdmin = {
        "staffName": "Super Admin",
        "doj": "2025-08-14",
        "username": "superadmin",
        "password": "supersecret123", // Avoid plain passwords in real apps!
        "comments": "Default hardcoded admin account",
      };

      try {
        await _firestore.collection("admins").add(defaultAdmin);
        Get.snackbar("Success", "Default admin created");
      } catch (e) {
        Get.snackbar("Error", "Failed to create default admin: $e");
      }
    }
  }

  void registerAdmin() {
    if (selectedStaff.isEmpty ||
        dojController.text.isEmpty ||
        usernameController.text.isEmpty ||
        passwordController.text.isEmpty) {
      Get.snackbar("Error", "Please fill all fields");
      return;
    }

    final newAdmin = {
      "staffName": selectedStaff.value,
      "doj": dojController.text,
      "username": usernameController.text,
      "password": passwordController.text,
      "comments": commentsController.text,
    };

    _firestore.collection("admins").add(newAdmin).then((_) {
      Get.snackbar("Success", "Admin registered successfully");
      clearForm();
    }).catchError((e) {
      Get.snackbar("Error", e.toString());
    });
  }

  void clearForm() {
    selectedStaff.value = '';
    dojController.clear();
    usernameController.clear();
    passwordController.clear();
    commentsController.clear();
  }
}
