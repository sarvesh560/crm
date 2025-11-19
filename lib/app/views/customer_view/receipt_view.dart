import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/receipt_controller.dart';
import '../../core/extensions.dart';

class ReceiptView extends StatelessWidget {
  final ReceiptController controller = Get.put(ReceiptController());

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context); // ✅ Required init

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Manage Customer',
          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(18)),
        ),
        backgroundColor: Colors.blue,
        actions: [
          Obx(() => Row(
            children: [
              Row(
                children: [
                  Radio<String>(
                    value: 'Student',
                    groupValue: controller.selectedUserType.value,
                    onChanged: (val) {
                      controller.selectedUserType.value = val!;
                    },
                  ),
                  Text(
                    'Student',
                    style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                  ),
                ],
              ),
              Row(
                children: [
                  Radio<String>(
                    value: 'Customer',
                    groupValue: controller.selectedUserType.value,
                    onChanged: (val) {
                      controller.selectedUserType.value = val!;
                    },
                  ),
                  Text(
                    'Customer',
                    style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                  ),
                ],
              ),
              SizedBox(width: ScreenUtilHelper.width(10)),
            ],
          )),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: controller.createReceipt,
        icon: Icon(Icons.add, size: ScreenUtilHelper.fontSize(18)),
        label: Text(
          'Create',
          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(ScreenUtilHelper.width(10)),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: Icon(Icons.search, size: ScreenUtilHelper.fontSize(18)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(8)),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: ScreenUtilHelper.width(10),
                  vertical: ScreenUtilHelper.height(12),
                ),
              ),
              style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
              onChanged: (val) => controller.searchQuery.value = val,
            ),
            SizedBox(height: ScreenUtilHelper.height(10)),
            Expanded(
              child: GetBuilder<ReceiptController>(
                builder: (controller) {
                  if (controller.paginatedReceipts.isEmpty) {
                    return Center(
                      child: Text(
                        'No Customer Receipt Found. Add Customer Receipt.',
                        style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                      ),
                    );
                  }

                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columnSpacing: ScreenUtilHelper.width(20),
                      columns: [
                        _buildDataColumn('S.No'),
                        _buildDataColumn('Customer Name'),
                        _buildDataColumn('Receipt Type'),
                        _buildDataColumn('Payment Type'),
                        _buildDataColumn('Paying Amount'),
                        _buildDataColumn('Balance Amount'),
                        _buildDataColumn('Receipt Date'),
                        _buildDataColumn('Action'),
                      ],
                      rows: controller.paginatedReceipts
                          .asMap()
                          .entries
                          .map((entry) {
                        int index = entry.key;
                        final receipt = entry.value;

                        return DataRow(cells: [
                          DataCell(Text(
                            '${controller.currentPage * controller.pageSize + index + 1}',
                            style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)),
                          )),
                          DataCell(Text(receipt.customerName,
                              style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                          DataCell(Text(receipt.receiptType,
                              style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                          DataCell(Text(receipt.paymentType,
                              style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                          DataCell(Text(receipt.payingAmount.toStringAsFixed(2),
                              style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                          DataCell(Text(receipt.balanceAmount.toStringAsFixed(2),
                              style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                          DataCell(Text(
                            '${receipt.receiptDate.toLocal().toString().split(' ')[0]}',
                            style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)),
                          )),
                          DataCell(
                            IconButton(
                              icon: Icon(Icons.edit, size: ScreenUtilHelper.fontSize(18)),
                              onPressed: () {
                                // TODO: Implement edit
                              },
                            ),
                          ),
                        ]);
                      }).toList(),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: ScreenUtilHelper.height(10)),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GetBuilder<ReceiptController>(
                  builder: (controller) => TextButton(
                    onPressed: controller.currentPage == 0 ? null : controller.prevPage,
                    child: Text(
                      'Prev',
                      style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                    ),
                  ),
                ),
                GetBuilder<ReceiptController>(
                  builder: (controller) => TextButton(
                    onPressed:
                    (controller.currentPage + 1) * controller.pageSize >= controller.filteredReceipts.length
                        ? null
                        : controller.nextPage,
                    child: Text(
                      'Next',
                      style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  DataColumn _buildDataColumn(String label) {
    return DataColumn(
      label: Text(
        label,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: ScreenUtilHelper.fontSize(13),
        ),
      ),
    );
  }
}
