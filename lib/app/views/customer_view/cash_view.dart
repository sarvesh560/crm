import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/cah_controller.dart';
import '../../core/extensions.dart';
import '../../models/customer_model.dart';

class CashInView extends StatelessWidget {
  final CashInController controller = Get.put(CashInController());

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context); // Initialize for responsiveness

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Create Customer Cash In',
          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(18)),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, size: ScreenUtilHelper.fontSize(22)),
          onPressed: () => Get.back(),
        ),
        actions: [
          Obx(() => Row(
            children: [
              Radio<String>(
                value: 'Student',
                groupValue: controller.selectedUserType.value,
                onChanged: (val) =>
                controller.selectedUserType.value = val!,
                activeColor: Colors.white,
              ),
              Text(
                'Student',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: ScreenUtilHelper.fontSize(14),
                ),
              ),
              Radio<String>(
                value: 'Customer',
                groupValue: controller.selectedUserType.value,
                onChanged: (val) =>
                controller.selectedUserType.value = val!,
                activeColor: Colors.white,
              ),
              Text(
                'Customer',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: ScreenUtilHelper.fontSize(14),
                ),
              ),
              SizedBox(width: ScreenUtilHelper.width(10)),
            ],
          ))
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(ScreenUtilHelper.width(16)),
        child: Obx(
              () => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Customer Name:",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: ScreenUtilHelper.fontSize(15),
                ),
              ),
              SizedBox(height: ScreenUtilHelper.height(8)),

              // Dropdown
              DropdownButtonFormField<CustomerModel>(
                isExpanded: true,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius:
                    BorderRadius.circular(ScreenUtilHelper.radius(8)),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: ScreenUtilHelper.width(12),
                    vertical: ScreenUtilHelper.height(14),
                  ),
                ),
                hint: Text(
                  "Select Customer",
                  style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                ),
                value: controller.selectedCustomer.value,
                onChanged: (CustomerModel? value) {
                  controller.selectedCustomer.value = value;
                },
                items: controller.customers.map((customer) {
                  return DropdownMenuItem(
                    value: customer,
                    child: Text(
                      customer.name,
                      style:
                      TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                    ),
                  );
                }).toList(),
              ),

              SizedBox(height: ScreenUtilHelper.height(16)),

              // Balance fields
              Row(
                children: [
                  Expanded(
                    child: _buildReadOnlyField(
                      label: "Current Balance:",
                      value: controller.currentBalance.toStringAsFixed(2),
                    ),
                  ),
                  SizedBox(width: ScreenUtilHelper.width(16)),
                  Expanded(
                    child: _buildReadOnlyField(
                      label: "Remaining Amount:",
                      value: controller.remainingAmount.toStringAsFixed(2),
                    ),
                  ),
                ],
              ),

              SizedBox(height: ScreenUtilHelper.height(16)),

              // Paid Amount
              Text(
                "Paid Amount:",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: ScreenUtilHelper.fontSize(15),
                ),
              ),
              SizedBox(height: ScreenUtilHelper.height(8)),
              TextField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius:
                    BorderRadius.circular(ScreenUtilHelper.radius(8)),
                  ),
                  hintText: "Enter paid amount",
                  hintStyle:
                  TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: ScreenUtilHelper.width(12),
                    vertical: ScreenUtilHelper.height(12),
                  ),
                ),
                onChanged: (val) => controller.paidAmount.value = val,
              ),

              SizedBox(height: ScreenUtilHelper.height(16)),

              // Payment Type
              Text(
                "Payment Type:",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: ScreenUtilHelper.fontSize(15),
                ),
              ),
              Column(
                children: controller.paymentOptions.map((type) {
                  return CheckboxListTile(
                    title: Text(
                      type,
                      style:
                      TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                    ),
                    value: controller.selectedPaymentTypes.contains(type),
                    onChanged: (selected) {
                      controller.togglePaymentType(type, selected ?? false);
                    },
                    contentPadding: EdgeInsets.zero,
                  );
                }).toList(),
              ),

              SizedBox(height: ScreenUtilHelper.height(16)),

              // Comments
              Text(
                "Comments:",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: ScreenUtilHelper.fontSize(15),
                ),
              ),
              SizedBox(height: ScreenUtilHelper.height(8)),
              TextField(
                maxLines: 3,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius:
                    BorderRadius.circular(ScreenUtilHelper.radius(8)),
                  ),
                  hintText: "Enter comments",
                  hintStyle:
                  TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: ScreenUtilHelper.width(12),
                    vertical: ScreenUtilHelper.height(12),
                  ),
                ),
                onChanged: (val) => controller.comment.value = val,
              ),

              SizedBox(height: ScreenUtilHelper.height(30)),

              // Submit Button
              Center(
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        vertical: ScreenUtilHelper.height(16),
                      ),
                      textStyle: TextStyle(
                        fontSize: ScreenUtilHelper.fontSize(16),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    onPressed: controller.onSubmit,
                    child: const Text("Submit"),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReadOnlyField({required String label, required String value}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: ScreenUtilHelper.fontSize(15),
          ),
        ),
        SizedBox(height: ScreenUtilHelper.height(8)),
        TextField(
          readOnly: true,
          controller: TextEditingController(text: value),
          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(8)),
            ),
            isDense: true,
            contentPadding: EdgeInsets.symmetric(
              horizontal: ScreenUtilHelper.width(10),
              vertical: ScreenUtilHelper.height(10),
            ),
          ),
        ),
      ],
    );
  }
}
