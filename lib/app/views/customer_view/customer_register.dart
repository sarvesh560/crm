import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/customer_controller.dart';
import '../../core/extensions.dart';

class RegisterCustomerView extends StatelessWidget {
  final CustomerController controller = Get.put(CustomerController());

  RegisterCustomerView({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context); // ✅ Init screen util

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Register Customer',
          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(18)),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.all(ScreenUtilHelper.width(16)),
            child: Text(
              "Customer > Add Customer",
              style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(ScreenUtilHelper.width(24)),
        child: Column(
          children: [
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.receipt_long, size: ScreenUtilHelper.fontSize(18)),
                  label: Text(
                    "GST Invoice",
                    style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtilHelper.height(20)),
            _buildFormFields(),
            SizedBox(height: ScreenUtilHelper.height(30)),
            ElevatedButton(
              onPressed: controller.submitForm,
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtilHelper.width(40),
                  vertical: ScreenUtilHelper.height(12),
                ),
                backgroundColor: Colors.blue,
              ),
              child: Text(
                "Create",
                style: TextStyle(fontSize: ScreenUtilHelper.fontSize(16)),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildFormFields() {
    return Column(
      children: [
        Row(
          children: [
            _buildTextField("Client Name", controller.name),
            _buildTextField("Address", controller.address),
          ],
        ),
        SizedBox(height: ScreenUtilHelper.height(12)),
        Row(
          children: [
            _buildTextField("Contact Number", controller.contactNumber),
            _buildDatePicker(),
          ],
        ),
        SizedBox(height: ScreenUtilHelper.height(12)),
        Row(
          children: [
            _buildStateDropdown(),
            _buildTextField("Invoice No", controller.invoiceNo),
          ],
        ),
        SizedBox(height: ScreenUtilHelper.height(12)),
        Row(
          children: [
            _buildTextField("GST IN", controller.gstIn),
          ],
        ),
      ],
    );
  }

  Widget _buildTextField(String label, RxString obsVar) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.all(ScreenUtilHelper.width(8)),
        child: TextField(
          onChanged: (val) => obsVar.value = val,
          decoration: InputDecoration(
            labelText: label,
            labelStyle: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(8)),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: ScreenUtilHelper.width(12),
              vertical: ScreenUtilHelper.height(12),
            ),
          ),
          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
        ),
      ),
    );
  }

  Widget _buildDatePicker() {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.all(ScreenUtilHelper.width(8)),
        child: Obx(() {
          return TextField(
            readOnly: true,
            onTap: () async {
              final picked = await showDatePicker(
                context: Get.context!,
                initialDate: DateTime.now(),
                firstDate: DateTime(2000),
                lastDate: DateTime(2100),
              );
              if (picked != null) controller.setDate(picked);
            },
            controller: TextEditingController(
              text: controller.date.value != null
                  ? "${controller.date.value!.day}-${controller.date.value!.month}-${controller.date.value!.year}"
                  : "",
            ),
            decoration: InputDecoration(
              labelText: "Date",
              labelStyle: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
              suffixIcon: Icon(Icons.calendar_today, size: ScreenUtilHelper.fontSize(18)),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(8)),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: ScreenUtilHelper.width(12),
                vertical: ScreenUtilHelper.height(12),
              ),
            ),
            style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
          );
        }),
      ),
    );
  }

  Widget _buildStateDropdown() {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.all(ScreenUtilHelper.width(8)),
        child: Obx(() {
          return DropdownButtonFormField<String>(
            value: controller.state.value.isEmpty ? null : controller.state.value,
            items: controller.stateList
                .map((e) => DropdownMenuItem<String>(
              value: e,
              child: Text(e, style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14))),
            ))
                .toList(),
            onChanged: (val) => controller.state.value = val ?? '',
            decoration: InputDecoration(
              labelText: "State",
              labelStyle: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(8)),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: ScreenUtilHelper.width(12),
                vertical: ScreenUtilHelper.height(12),
              ),
            ),
          );
        }),
      ),
    );
  }
}
