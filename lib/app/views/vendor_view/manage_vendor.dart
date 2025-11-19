import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/vendor_controller.dart';
import '../../core/extensions.dart';

class VendorListView extends StatelessWidget {
  final VendorController vendorController = Get.put(VendorController());

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context); // ✅ initialize

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Manage Vendors",
          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(16)),
        ),
        actions: [
          IconButton(icon: Icon(Icons.mail, size: ScreenUtilHelper.width(20)), onPressed: () {}),
          IconButton(icon: Icon(Icons.notifications, size: ScreenUtilHelper.width(20)), onPressed: () {}),
          CircleAvatar(
            radius: ScreenUtilHelper.radius(16),
            child: Icon(Icons.person, size: ScreenUtilHelper.width(18)),
          ),
          SizedBox(width: ScreenUtilHelper.width(16)),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(ScreenUtilHelper.height(60)),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: ScreenUtilHelper.width(16),
              vertical: ScreenUtilHelper.height(8),
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search...',
                prefixIcon: Icon(Icons.search, size: ScreenUtilHelper.width(18)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(8)),
                ),
              ),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(ScreenUtilHelper.width(16)),
            child: Row(
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    // Add vendor logic
                  },
                  icon: Icon(Icons.add, size: ScreenUtilHelper.width(18)),
                  label: Text("Create", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14))),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(20)),
                    ),
                  ),
                ),
                Spacer(),
                Text(
                  "Vendors › Manage Vendors",
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: ScreenUtilHelper.fontSize(12),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Obx(() {
              if (vendorController.vendors.isEmpty) {
                return Center(
                  child: Text(
                    "No Vendors Found. Add Vendors",
                    style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                  ),
                );
              }

              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columnSpacing: ScreenUtilHelper.width(20),
                  columns: [
                    DataColumn(label: Text("S.No", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(12)))),
                    DataColumn(label: Text("Vendor Name", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(12)))),
                    DataColumn(label: Text("Vendor Type", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(12)))),
                    DataColumn(label: Text("Mobile Number", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(12)))),
                    DataColumn(label: Text("Email ID", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(12)))),
                    DataColumn(label: Text("Action", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(12)))),
                  ],
                  rows: List.generate(vendorController.vendors.length, (index) {
                    final vendor = vendorController.vendors[index];
                    return DataRow(cells: [
                      DataCell(Text("${index + 1}", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(12)))),
                      DataCell(Text(vendor.name, style: TextStyle(fontSize: ScreenUtilHelper.fontSize(12)))),
                      DataCell(Text(vendor.type, style: TextStyle(fontSize: ScreenUtilHelper.fontSize(12)))),
                      DataCell(Text(vendor.mobile, style: TextStyle(fontSize: ScreenUtilHelper.fontSize(12)))),
                      DataCell(Text(vendor.email, style: TextStyle(fontSize: ScreenUtilHelper.fontSize(12)))),
                      DataCell(
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red, size: ScreenUtilHelper.width(18)),
                          onPressed: () => vendorController.deleteVendor(vendor.id),
                        ),
                      ),
                    ]);
                  }),
                ),
              );
            }),
          ),
          Padding(
            padding: EdgeInsets.all(ScreenUtilHelper.width(16)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(onPressed: () {}, child: Text("Prev", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(12)))),
                SizedBox(width: ScreenUtilHelper.width(8)),
                TextButton(onPressed: () {}, child: Text("Next", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(12)))),
              ],
            ),
          )
        ],
      ),
    );
  }
}
