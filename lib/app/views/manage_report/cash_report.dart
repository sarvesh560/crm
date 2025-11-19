import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/cah_controller.dart';
import '../../controllers/customer_controller.dart';
import '../../controllers/student_controller.dart';
import '../../core/extensions.dart';

class DashboardView extends StatelessWidget {
  DashboardView({Key? key}) : super(key: key);

  final RegisterStudentController studentController =
  Get.put(RegisterStudentController());
  final CustomerController customerController =
  Get.put(CustomerController());
  final CashInController cashInController = Get.put(CashInController());

  Widget buildCard(String title, double value) {
    return Container(
      width: ScreenUtilHelper.width(180), // scaled width
      margin: EdgeInsets.all(ScreenUtilHelper.width(8)),
      padding: EdgeInsets.all(ScreenUtilHelper.width(16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(12)),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            blurRadius: ScreenUtilHelper.radius(3),
            color: Colors.grey.shade200,
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: ScreenUtilHelper.fontSize(14),
            ),
          ),
          SizedBox(height: ScreenUtilHelper.height(12)),
          Row(
            children: [
              Icon(
                Icons.bar_chart,
                color: Colors.blue,
                size: ScreenUtilHelper.width(20),
              ),
              SizedBox(width: ScreenUtilHelper.width(10)),
              Text(
                "Rs. ${value.toStringAsFixed(2)}",
                style: TextStyle(
                  fontSize: ScreenUtilHelper.fontSize(16),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  double calculateStudentTotal() {
    return studentController.students.fold(0.0, (sum, student) {
      return sum + double.tryParse(student.totalAmount ?? '0')!;
    });
  }

  double calculateCustomerBalance() {
    return customerController.customerList.fold(0.0, (sum, customer) {
      return sum + (customer.balance ?? 0.0);
    });
  }

  double calculateCashInTotal() {
    // Add logic if you maintain a cashInList in your CashInController
    return 0.0; // Placeholder
  }

  double calculateCashOutTotal() {
    // Add logic if you maintain a cashOutList
    return 0.0; // Placeholder
  }

  @override
  Widget build(BuildContext context) {
    // ✅ Initialize ScreenUtilHelper once
    ScreenUtilHelper.init(context);

    return Scaffold(
      appBar: AppBar(title: Text("Manage Reports")),
      backgroundColor: const Color(0xFFF5F5F5),
      body: Obx(
            () => SingleChildScrollView(
          padding: EdgeInsets.all(ScreenUtilHelper.width(16)),
          child: Wrap(
            spacing: ScreenUtilHelper.width(10),
            runSpacing: ScreenUtilHelper.height(10),
            children: [
              buildCard("Total Amount by Students", calculateStudentTotal()),
              buildCard("Total Amount by Customers", calculateCustomerBalance()),
              buildCard("Total Amount by CashIn", calculateCashInTotal()),
              buildCard("Total Amount In Cash Out", calculateCashOutTotal()),
            ],
          ),
        ),
      ),
    );
  }
}
