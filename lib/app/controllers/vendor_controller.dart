import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/vendor_model.dart';

class VendorController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  var vendors = <VendorModel>[].obs;

  // Form fields
  var name = ''.obs;
  var type = ''.obs;
  var mobile = ''.obs;
  var email = ''.obs;
  var address = ''.obs;
  var currentBalance = ''.obs;
  var paidAmount = ''.obs;
  var remainingAmount = ''.obs;
  var comments = ''.obs;

  @override
  void onInit() {
    super.onInit();
    listenToVendors();
  }

  void listenToVendors() {
    _firestore.collection('vendors').snapshots().listen((snapshot) {
      vendors.value = snapshot.docs.map((doc) {
        return VendorModel.fromMap(doc.data(), doc.id);
      }).toList();
    });
  }

  Future<void> submitVendor() async {
    final vendor = VendorModel(
      name: name.value,
      type: type.value,
      mobile: mobile.value,
      email: email.value,
      address: address.value,
      currentBalance: currentBalance.value,
      paidAmount: paidAmount.value,
      remainingAmount: remainingAmount.value,
      comments: comments.value,
    );

    try {
      await _firestore.collection('vendors').add(vendor.toMap());
      Get.snackbar("Success", "Vendor added successfully!");
      clearFields();
    } catch (e) {
      Get.snackbar("Error", "Failed to add vendor: $e");
    }
  }

  void clearFields() {
    name.value = '';
    type.value = '';
    mobile.value = '';
    email.value = '';
    address.value = '';
    currentBalance.value = '';
    paidAmount.value = '';
    remainingAmount.value = '';
    comments.value = '';
  }

  Future<void> deleteVendor(String id) async {
    try {
      await _firestore.collection('vendors').doc(id).delete();
      Get.snackbar("Deleted", "Vendor removed successfully!");
    } catch (e) {
      Get.snackbar("Error", "Failed to delete vendor: $e");
    }
  }

  Future<void> updateVendor(VendorModel vendor) async {
    try {
      await _firestore.collection('vendors').doc(vendor.id).update(vendor.toMap());
      Get.snackbar("Updated", "Vendor updated successfully!");
    } catch (e) {
      Get.snackbar("Error", "Failed to update vendor: $e");
    }
  }
}
