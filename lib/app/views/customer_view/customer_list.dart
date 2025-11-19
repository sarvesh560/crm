import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/customer_controller.dart';
import '../../core/extensions.dart';

class CustomerListView extends StatelessWidget {
  final controller = Get.put(CustomerController());

  CustomerListView({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context); // ✅ Initialize for scaling

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Manage Customers",
          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(18)),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(ScreenUtilHelper.width(16)),
        child: Column(
          children: [
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    // Navigate to add customer screen
                  },
                  icon: Icon(
                    Icons.person_add,
                    size: ScreenUtilHelper.fontSize(18),
                  ),
                  label: Text(
                    "Add Customer",
                    style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: EdgeInsets.symmetric(
                      horizontal: ScreenUtilHelper.width(16),
                      vertical: ScreenUtilHelper.height(12),
                    ),
                  ),
                ),
                SizedBox(width: ScreenUtilHelper.width(24)),
                Expanded(child: _buildSearchBox()),
              ],
            ),
            SizedBox(height: ScreenUtilHelper.height(20)),
            _buildCustomerTable(),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBox() {
    return TextField(
      decoration: InputDecoration(
        hintText: "Search By Client Name",
        hintStyle: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(8)),
        ),
        prefixIcon: Icon(
          Icons.search,
          size: ScreenUtilHelper.fontSize(20),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: ScreenUtilHelper.width(12),
          vertical: ScreenUtilHelper.height(10),
        ),
      ),
      onChanged: (value) => controller.searchQuery.value = value,
    );
  }

  Widget _buildCustomerTable() {
    return Expanded(
      child: Obx(() {
        final customers = controller.filteredCustomers;

        if (customers.isEmpty) {
          return Center(
            child: Text(
              "No Clients found. Add Clients.",
              style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
            ),
          );
        }

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            columnSpacing: ScreenUtilHelper.width(20),
            headingRowHeight: ScreenUtilHelper.height(48),
            dataRowHeight: ScreenUtilHelper.height(56),
            columns: [
              _buildColumn("#"),
              _buildColumn("Name"),
              _buildColumn("Address"),
              _buildColumn("Date"),
              _buildColumn("State"),
              _buildColumn("Contact"),
              _buildColumn("Invoice"),
              _buildColumn("GST IN"),
              _buildColumn("Actions"),
            ],
            rows: List.generate(customers.length, (index) {
              final customer = customers[index];
              return DataRow(cells: [
                DataCell(_textCell((index + 1).toString())),
                DataCell(_textCell(customer.name)),
                DataCell(_textCell(customer.address)),
                DataCell(_textCell(
                    "${customer.date.day}/${customer.date.month}/${customer.date.year}")),
                DataCell(_textCell(customer.state)),
                DataCell(_textCell(customer.contactNumber)),
                DataCell(_textCell(customer.invoiceNo)),
                DataCell(_textCell(customer.gstIn)),
                DataCell(Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.edit, size: ScreenUtilHelper.fontSize(18)),
                      onPressed: () {
                        // Edit logic
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.delete, size: ScreenUtilHelper.fontSize(18)),
                      onPressed: () {
                        // Delete logic
                      },
                    ),
                  ],
                )),
              ]);
            }),
          ),
        );
      }),
    );
  }

  DataColumn _buildColumn(String label) {
    return DataColumn(
      label: Text(
        label,
        style: TextStyle(
          fontSize: ScreenUtilHelper.fontSize(14),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _textCell(String value) {
    return Text(
      value,
      style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)),
    );
  }
}
