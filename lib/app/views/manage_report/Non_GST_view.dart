import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/invoice_controller.dart';
import '../../core/extensions.dart';
import '../../models/invoice_models.dart';

class InvoiceScreen extends StatelessWidget {
  final InvoiceController controller = Get.put(InvoiceController());

  @override
  Widget build(BuildContext context) {
    // ✅ Initialize ScreenUtilHelper
    ScreenUtilHelper.init(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Estimated Bill',
          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(16)),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(ScreenUtilHelper.width(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Client dropdown
            Text(
              'INVOICE TO:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: ScreenUtilHelper.fontSize(14),
              ),
            ),
            Obx(() => DropdownButton<Client>(
              value: controller.selectedClient.value,
              hint: Text(
                'Select a Client',
                style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)),
              ),
              isExpanded: true,
              items: controller.clients.map((client) {
                return DropdownMenuItem<Client>(
                  value: client,
                  child: Text(
                    client.name,
                    style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)),
                  ),
                );
              }).toList(),
              onChanged: (client) =>
              controller.selectedClient.value = client,
            )),
            SizedBox(height: ScreenUtilHelper.height(20)),

            // Invoice items table header
            Row(
              children: [
                Expanded(
                    flex: 3,
                    child: Text(
                      'DESCRIPTION',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: ScreenUtilHelper.fontSize(13)),
                    )),
                Expanded(
                    flex: 2,
                    child: Text(
                      'QUANTITY',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: ScreenUtilHelper.fontSize(13)),
                    )),
                Expanded(
                    flex: 2,
                    child: Text(
                      'UNIT PRICE',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: ScreenUtilHelper.fontSize(13)),
                    )),
                Expanded(
                    flex: 2,
                    child: Text(
                      'TOTAL',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: ScreenUtilHelper.fontSize(13)),
                    )),
                SizedBox(width: ScreenUtilHelper.width(40)),
              ],
            ),

            SizedBox(height: ScreenUtilHelper.height(8)),

            // Invoice items list
            Expanded(
              child: Obx(() => ListView.builder(
                itemCount: controller.invoiceItems.length,
                itemBuilder: (context, index) {
                  final item = controller.invoiceItems[index];
                  return Padding(
                    padding: EdgeInsets.symmetric(
                        vertical: ScreenUtilHelper.height(6)),
                    child: Row(
                      children: [
                        // Description
                        Expanded(
                          flex: 3,
                          child: TextFormField(
                            initialValue: item.description,
                            style: TextStyle(
                                fontSize: ScreenUtilHelper.fontSize(13)),
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    ScreenUtilHelper.radius(4)),
                              ),
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: ScreenUtilHelper.width(8),
                                vertical: ScreenUtilHelper.height(10),
                              ),
                            ),
                            onChanged: (value) => controller
                                .updateItemDescription(index, value),
                          ),
                        ),
                        SizedBox(width: ScreenUtilHelper.width(8)),

                        // Quantity
                        Expanded(
                          flex: 2,
                          child: TextFormField(
                            initialValue: item.qty.toString(),
                            style: TextStyle(
                                fontSize: ScreenUtilHelper.fontSize(13)),
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    ScreenUtilHelper.radius(4)),
                              ),
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: ScreenUtilHelper.width(8),
                                vertical: ScreenUtilHelper.height(10),
                              ),
                            ),
                            onChanged: (value) =>
                                controller.updateItemQty(index, value),
                          ),
                        ),
                        SizedBox(width: ScreenUtilHelper.width(8)),

                        // Unit Price
                        Expanded(
                          flex: 2,
                          child: TextFormField(
                            initialValue: item.unitPrice.toStringAsFixed(2),
                            style: TextStyle(
                                fontSize: ScreenUtilHelper.fontSize(13)),
                            keyboardType:
                            TextInputType.numberWithOptions(decimal: true),
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    ScreenUtilHelper.radius(4)),
                              ),
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: ScreenUtilHelper.width(8),
                                vertical: ScreenUtilHelper.height(10),
                              ),
                            ),
                            onChanged: (value) =>
                                controller.updateItemUnitPrice(index, value),
                          ),
                        ),
                        SizedBox(width: ScreenUtilHelper.width(8)),

                        // Total (read-only)
                        Expanded(
                          flex: 2,
                          child: Container(
                            padding:
                            EdgeInsets.all(ScreenUtilHelper.width(12)),
                            alignment: Alignment.centerRight,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey),
                              borderRadius: BorderRadius.circular(
                                  ScreenUtilHelper.radius(4)),
                            ),
                            child: Text(
                              '₹${item.price.toStringAsFixed(2)}',
                              style: TextStyle(
                                  fontSize: ScreenUtilHelper.fontSize(13)),
                            ),
                          ),
                        ),
                        SizedBox(width: ScreenUtilHelper.width(8)),

                        // Delete button
                        IconButton(
                          icon: Icon(
                            Icons.delete,
                            color: Colors.red,
                            size: ScreenUtilHelper.width(20),
                          ),
                          onPressed: () => controller.removeItem(index),
                        ),
                      ],
                    ),
                  );
                },
              )),
            ),

            // Add item button
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton.icon(
                onPressed: controller.addItem,
                icon: Icon(Icons.add, size: ScreenUtilHelper.width(18)),
                label: Text(
                  'Add Item',
                  style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                ),
              ),
            ),

            SizedBox(height: ScreenUtilHelper.height(20)),

            // Subtotal, IGST, Total
            Obx(() {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Subtotal: ₹${controller.subTotal.toStringAsFixed(2)}',
                    style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)),
                  ),
                  Text(
                    'IGST (18%): ₹${controller.igst.toStringAsFixed(2)}',
                    style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)),
                  ),
                  Divider(),
                  Text(
                    'Total: ₹${controller.total.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: ScreenUtilHelper.fontSize(18),
                    ),
                  ),
                ],
              );
            }),

            SizedBox(height: ScreenUtilHelper.height(20)),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  onPressed: controller.saveInvoice,
                  child: Text(
                    'Save',
                    style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                  ),
                ),
                SizedBox(width: ScreenUtilHelper.width(12)),
                ElevatedButton(
                  onPressed: controller.printInvoice,
                  child: Text(
                    'Print',
                    style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
