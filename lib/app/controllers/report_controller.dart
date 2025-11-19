import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DashboardController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ✅ You must define these variables
  var studentTotalAmount = 0.0.obs;
  var customerTotalBalance = 0.0.obs;
  var cashInTotal = 0.0.obs;
  var cashOutTotal = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    fetchDashboardData();
  }

  Future<void> fetchDashboardData() async {
    await Future.wait([
      _fetchStudentTotal(),
      _fetchCustomerTotal(),
      _fetchCashInTotal(),
      _fetchCashOutTotal(),
    ]);
  }

  Future<void> _fetchStudentTotal() async {
    final snapshot = await _firestore.collection('students').get();
    double total = 0;
    for (var doc in snapshot.docs) {
      total += double.tryParse(doc['totalAmount'] ?? '0') ?? 0;
    }
    studentTotalAmount.value = total;
  }

  Future<void> _fetchCustomerTotal() async {
    final snapshot = await _firestore.collection('customers').get();
    double total = 0;
    for (var doc in snapshot.docs) {
      total += (doc['balance'] ?? 0).toDouble();
    }
    customerTotalBalance.value = total;
  }

  Future<void> _fetchCashInTotal() async {
    final snapshot = await _firestore.collection('cashin').get();
    double total = 0;
    for (var doc in snapshot.docs) {
      total += double.tryParse(doc['paidAmount'].toString()) ?? 0;
    }
    cashInTotal.value = total;
  }

  Future<void> _fetchCashOutTotal() async {
    final snapshot = await _firestore.collection('cashout').get();
    double total = 0;
    for (var doc in snapshot.docs) {
      total += double.tryParse(doc['paidAmount'].toString()) ?? 0;
    }
    cashOutTotal.value = total;
  }
}
