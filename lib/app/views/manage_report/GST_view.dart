import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/invoice_controller.dart';
import '../../core/extensions.dart';
import '../../models/invoice_models.dart';

class InvoiceView extends StatelessWidget {
  final InvoiceController controller = Get.put(InvoiceController());

  InvoiceView({Key? key}) : super(key: key);

  Widget buildInvoiceItem(int index) {
    final item = controller.invoiceItems[index];

    return Padding(
      padding: EdgeInsets.symmetric(vertical: ScreenUtilHelper.height(6)),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: TextField(
              controller: TextEditingController(text: item.description)
                ..selection = TextSelection.collapsed(offset: item.description.length),
              onChanged: (val) => controller.updateItemDescription(index, val),
              decoration: InputDecoration(
                hintText: 'Description',
                contentPadding: EdgeInsets.symmetric(
                  horizontal: ScreenUtilHelper.width(8),
                  vertical: ScreenUtilHelper.height(8),
                ),
              ),
            ),
          ),
          SizedBox(width: ScreenUtilHelper.width(8)),
          Expanded(
            child: TextField(
              controller: TextEditingController(text: item.qty.toString())
                ..selection = TextSelection.collapsed(offset: item.qty.toString().length),
              keyboardType: TextInputType.number,
              onChanged: (val) => controller.updateItemQty(index, val),
              decoration: InputDecoration(
                hintText: 'Qty',
                contentPadding: EdgeInsets.all(ScreenUtilHelper.scaleAll(8)),
              ),
            ),
          ),
          SizedBox(width: ScreenUtilHelper.width(8)),
          Expanded(
            child: TextField(
              controller: TextEditingController(text: item.unitPrice.toStringAsFixed(2))
                ..selection = TextSelection.collapsed(offset: item.unitPrice.toStringAsFixed(2).length),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              onChanged: (val) => controller.updateItemUnitPrice(index, val),
              decoration: InputDecoration(
                hintText: 'Unit Price',
                contentPadding: EdgeInsets.all(ScreenUtilHelper.scaleAll(8)),
              ),
            ),
          ),
          SizedBox(width: ScreenUtilHelper.width(8)),
          Expanded(
            child: Text(
              item.price.toStringAsFixed(2),
              textAlign: TextAlign.right,
              style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
            ),
          ),
          IconButton(
            icon: Icon(Icons.delete, color: Colors.red, size: ScreenUtilHelper.scaleAll(22)),
            onPressed: () => controller.removeItem(index),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context); // ✅ Init screen utils

    return Scaffold(
      appBar: AppBar(
        title: Text('Invoice', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(18))),
      ),
      body: Padding(
        padding: EdgeInsets.all(ScreenUtilHelper.width(16)),
        child: Column(
          children: [
            Obx(() => DropdownButton<Client>(
              hint: Text('Select a Client', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14))),
              value: controller.selectedClient.value,
              onChanged: (val) => controller.selectedClient.value = val,
              items: controller.clients.map((c) {
                return DropdownMenuItem<Client>(
                  value: c,
                  child: Text(c.name, style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14))),
                );
              }).toList(),
            )),
            SizedBox(height: ScreenUtilHelper.height(20)),
            Obx(() => Column(
              children: [
                Row(
                  children: [
                    Expanded(flex: 3, child: Text('Description', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)))),
                    Expanded(child: Text('Qty', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)))),
                    Expanded(child: Text('Unit Price', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)))),
                    Expanded(child: Text('Price', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)))),
                    SizedBox(width: ScreenUtilHelper.width(48)),
                  ],
                ),
                SizedBox(height: ScreenUtilHelper.height(8)),
                ...List.generate(
                  controller.invoiceItems.length,
                      (index) => buildInvoiceItem(index),
                ),
                SizedBox(height: ScreenUtilHelper.height(10)),
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton.icon(
                    onPressed: controller.addItem,
                    icon: Icon(Icons.add, size: ScreenUtilHelper.scaleAll(18)),
                    label: Text('Add Item', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14))),
                  ),
                ),
              ],
            )),
            Spacer(),
            Obx(() => Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('Sub Total: ₹${controller.subTotal.toStringAsFixed(2)}', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14))),
                Text('IGST (18%): ₹${controller.igst.toStringAsFixed(2)}', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14))),
                Text(
                  'Total: ₹${controller.total.toStringAsFixed(2)}',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: ScreenUtilHelper.fontSize(18)),
                ),
              ],
            )),
            SizedBox(height: ScreenUtilHelper.height(20)),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  onPressed: controller.saveInvoice,
                  child: Text('Save', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14))),
                ),
                SizedBox(width: ScreenUtilHelper.width(10)),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  onPressed: controller.printInvoice,
                  child: Text('Print', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14))),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
