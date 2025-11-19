import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../models/customer_model.dart';

class CustomerController extends GetxController {
  var name = ''.obs;
  var address = ''.obs;
  var contactNumber = ''.obs;
  var date = Rx<DateTime?>(null);
  var state = ''.obs;
  var invoiceNo = ''.obs;
  var gstIn = ''.obs;
  var balance = 0.0.obs; // ✅ New observable field

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final List<String> stateList = [
    'Tamil Nadu',
    'Kerala',
    'Karnataka',
    'Andhra Pradesh',
    'Maharashtra',
    'Delhi',
  ];

  var customerList = <CustomerModel>[].obs;
  var searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCustomers();
  }

  void fetchCustomers() {
    _firestore.collection('customers').snapshots().listen((snapshot) {
      customerList.value = snapshot.docs.map((doc) {
        return CustomerModel.fromMap(doc.data(), id: '').copyWith(id: doc.id);
      }).toList();
    });
  }

  List<CustomerModel> get filteredCustomers {
    if (searchQuery.value.isEmpty) {
      return customerList;
    } else {
      return customerList
          .where((customer) => customer.name
          .toLowerCase()
          .contains(searchQuery.value.toLowerCase()))
          .toList();
    }
  }

  void setDate(DateTime pickedDate) {
    date.value = pickedDate;
  }

  Future<void> submitForm() async {
    if (name.isEmpty || contactNumber.isEmpty || date.value == null || state.isEmpty) {
      Get.snackbar("Error", "Please fill all required fields.");
      return;
    }

    final customer = CustomerModel(
      id: '', // Firebase will auto-generate
      name: name.value,
      address: address.value,
      contactNumber: contactNumber.value,
      date: date.value!,
      state: state.value,
      invoiceNo: invoiceNo.value,
      gstIn: gstIn.value,
      balance: balance.value, // ✅ Set default balance
    );

    try {
      await _firestore.collection('customers').add(customer.toMap());
      Get.snackbar("Success", "Customer registered successfully!");

      // Clear form
      name.value = '';
      address.value = '';
      contactNumber.value = '';
      date.value = null;
      state.value = '';
      invoiceNo.value = '';
      gstIn.value = '';
      balance.value = 0.0;
    } catch (e) {
      Get.snackbar("Error", "Failed to register customer: $e");
    }
  }

  Future<void> deleteCustomer(CustomerModel customer) async {
    try {
      final docRef = _firestore.collection('customers').doc(customer.id);
      await docRef.delete();
      Get.snackbar("Deleted", "Customer deleted successfully.");
    } catch (e) {
      Get.snackbar("Error", "Failed to delete customer: $e");
    }
  }
}
