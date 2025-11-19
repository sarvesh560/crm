import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/vendor_controller.dart';
import '../../core/extensions.dart';

class VendorRegisterView extends StatelessWidget {
  final VendorController controller = Get.put(VendorController());

  VendorRegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context); // ✅ init

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Register Vendor',
          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(16)),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(ScreenUtilHelper.width(24)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(bottom: ScreenUtilHelper.height(16)),
              child: Text(
                "Vendor > Add Vendor",
                style: TextStyle(fontSize: ScreenUtilHelper.fontSize(16)),
              ),
            ),
            _buildFormFields(),
            SizedBox(height: ScreenUtilHelper.height(30)),
            Center(
              child: ElevatedButton(
                onPressed: controller.submitVendor,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: ScreenUtilHelper.width(40),
                    vertical: ScreenUtilHelper.height(12),
                  ),
                  backgroundColor: Colors.blue,
                ),
                child: Text(
                  "Submit",
                  style: TextStyle(fontSize: ScreenUtilHelper.fontSize(16)),
                ),
              ),
            ),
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
            _buildTextField("Vendor Name", controller.name),
            _buildTextField("Vendor Type", controller.type),
          ],
        ),
        SizedBox(height: ScreenUtilHelper.height(12)),
        Row(
          children: [
            _buildTextField("Mobile Number", controller.mobile),
            _buildTextField("Email ID", controller.email),
          ],
        ),
        SizedBox(height: ScreenUtilHelper.height(12)),
        Row(
          children: [
            _buildTextField("Current Balance", controller.currentBalance),
            _buildTextField("Paid Amount", controller.paidAmount),
          ],
        ),
        SizedBox(height: ScreenUtilHelper.height(12)),
        Row(
          children: [
            _buildTextField("Remaining Amount", controller.remainingAmount),
            SizedBox(width: ScreenUtilHelper.width(8)), // spacing
            Expanded(child: Container()), // filler
          ],
        ),
        SizedBox(height: ScreenUtilHelper.height(12)),
        _buildTextField("Address", controller.address, maxLines: 3, isFullWidth: true),
        _buildTextField("Comments", controller.comments, maxLines: 3, isFullWidth: true),
      ],
    );
  }

  Widget _buildTextField(String label, RxString value,
      {int maxLines = 1, bool isFullWidth = false}) {
    return Expanded(
      flex: isFullWidth ? 0 : 1,
      child: Padding(
        padding: EdgeInsets.all(ScreenUtilHelper.width(8)),
        child: Obx(() => TextField(
          controller: TextEditingController(text: value.value)
            ..selection = TextSelection.collapsed(offset: value.value.length),
          onChanged: (text) => value.value = text,
          maxLines: maxLines,
          decoration: InputDecoration(
            labelText: label,
            labelStyle: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(8)),
            ),
          ),
          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
        )),
      ),
    );
  }
}
