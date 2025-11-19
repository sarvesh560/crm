import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/customer_model.dart';

class CashInController extends GetxController {
  var selectedUserType = 'Customer'.obs;
  var customers = <CustomerModel>[].obs;
  var selectedCustomer = Rxn<CustomerModel>();

  var paidAmount = ''.obs;
  var comment = ''.obs;

  // Payment type list & selected options
  final paymentOptions = ['Cash', 'Bank', 'Online Pay'];
  var selectedPaymentTypes = <String>[].obs;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  double get currentBalance => selectedCustomer.value?.balance ?? 0.0;

  double get remainingAmount {
    final paid = double.tryParse(paidAmount.value) ?? 0.0;
    return currentBalance - paid;
  }

  Future<void> fetchCustomers() async {
    final snapshot = await _firestore.collection('customers').get();
    final fetchedCustomers = snapshot.docs.map((doc) {
      return CustomerModel.fromMap(doc.data(), id: doc.id);
    }).toList();

    customers.value = fetchedCustomers;

    // Ensure the selected customer still exists in the new list
    if (selectedCustomer.value != null) {
      final match = customers.firstWhereOrNull(
            (c) => c.id == selectedCustomer.value!.id,
      );
      selectedCustomer.value = match; // null if not found
    }
  }

  void togglePaymentType(String type, bool isSelected) {
    if (isSelected) {
      if (!selectedPaymentTypes.contains(type)) {
        selectedPaymentTypes.add(type);
      }
    } else {
      selectedPaymentTypes.remove(type);
    }
  }

  Future<void> onSubmit() async {
    if (selectedCustomer.value == null || paidAmount.value.isEmpty) {
      Get.snackbar("Error", "Please fill all required fields");
      return;
    }

    if (selectedPaymentTypes.isEmpty) {
      Get.snackbar("Error", "Please select at least one payment type");
      return;
    }

    final paid = double.tryParse(paidAmount.value) ?? 0.0;
    final updatedCustomer = selectedCustomer.value!.copyWith(
      balance: selectedCustomer.value!.balance - paid,
    );

    try {
      await _firestore
          .collection('customers')
          .doc(updatedCustomer.id)
          .update(updatedCustomer.toMap());

      // Update in-memory list
      final index = customers.indexWhere((c) => c.id == updatedCustomer.id);
      if (index != -1) customers[index] = updatedCustomer;

      Get.snackbar("Success", "Cash In Submitted");
      clearForm();
    } catch (e) {
      Get.snackbar("Error", "Failed to submit: $e");
    }
  }

  void clearForm() {
    paidAmount.value = '';
    comment.value = '';
    selectedPaymentTypes.clear();
    selectedCustomer.value = null; // ✅ prevents dropdown crash
  }

  @override
  void onInit() {
    super.onInit();
    fetchCustomers();
  }
}
