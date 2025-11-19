import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/invoice_controller.dart';
import '../../core/extensions.dart';

class SetInvoiceIdScreen extends StatelessWidget {
  final InvoiceController controller = Get.put(InvoiceController());
  final TextEditingController idController = TextEditingController();

  SetInvoiceIdScreen({super.key}) {
    if (controller.invoiceId.value.isEmpty) {
      controller.generateInvoiceId();
    }
    idController.text = controller.invoiceId.value;
  }

  @override
  Widget build(BuildContext context) {
    // ✅ initialize helper once per screen
    ScreenUtilHelper.init(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Set Invoice ID",
          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(18)),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(ScreenUtilHelper.width(16)),
        child: Column(
          children: [
            SizedBox(height: ScreenUtilHelper.height(40)),
            TextField(
              controller: idController,
              style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
              decoration: InputDecoration(
                labelText: "Invoice ID",
                labelStyle: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(8)),
                ),
              ),
            ),
            SizedBox(height: ScreenUtilHelper.height(20)),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  final newId = idController.text.trim();
                  if (newId.isEmpty) {
                    Get.snackbar('Error', 'Invoice ID cannot be empty');
                    return;
                  }
                  controller.setInvoiceId(newId);
                  Get.back();
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: ScreenUtilHelper.width(20),
                    vertical: ScreenUtilHelper.height(12),
                  ),
                  textStyle: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                ),
                child: const Text("Set ID"),
              ),
            ),
            SizedBox(height: ScreenUtilHelper.height(20)),
            Obx(() => Text(
              "Current ID: ${controller.invoiceId.value}",
              style: TextStyle(fontSize: ScreenUtilHelper.fontSize(16)),
            )),
          ],
        ),
      ),
    );
  }
}
