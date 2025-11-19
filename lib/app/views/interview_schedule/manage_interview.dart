import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/interview_controller.dart';
import '../../core/extensions.dart';

class ManageInterviewScreen extends StatelessWidget {
  final InterviewController controller = Get.put(InterviewController());

  @override
  Widget build(BuildContext context) {
    // ✅ Initialize screen util
    ScreenUtilHelper.init(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Manage Interview",
          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(18)),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(ScreenUtilHelper.width(16)), // ✅ responsive padding
        child: Column(
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    Get.toNamed('/interview-register');
                  },
                  icon: Icon(Icons.add, size: ScreenUtilHelper.fontSize(18)),
                  label: Text(
                    "Schedule",
                    style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: EdgeInsets.symmetric(
                      horizontal: ScreenUtilHelper.width(12),
                      vertical: ScreenUtilHelper.height(8),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        ScreenUtilHelper.radius(8),
                      ),
                    ),
                  ),
                ),
                Text(
                  "Manage Interview",
                  style: TextStyle(
                    fontSize: ScreenUtilHelper.fontSize(18),
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtilHelper.height(20)),

            // Table
            Expanded(
              child: Obx(() => SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columnSpacing: ScreenUtilHelper.width(16),
                  headingRowHeight: ScreenUtilHelper.height(40),
                  dataRowHeight: ScreenUtilHelper.height(44),
                  columns: [
                    DataColumn(label: Text("#", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14), fontWeight: FontWeight.bold))),
                    DataColumn(label: Text("Created", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14), fontWeight: FontWeight.bold))),
                    DataColumn(label: Text("Name", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14), fontWeight: FontWeight.bold))),
                    DataColumn(label: Text("Qualif", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14), fontWeight: FontWeight.bold))),
                    DataColumn(label: Text("YOP", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14), fontWeight: FontWeight.bold))),
                    DataColumn(label: Text("Mobile", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14), fontWeight: FontWeight.bold))),
                    DataColumn(label: Text("Location", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14), fontWeight: FontWeight.bold))),
                    DataColumn(label: Text("Job Role", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14), fontWeight: FontWeight.bold))),
                    DataColumn(label: Text("FolUps", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14), fontWeight: FontWeight.bold))),
                    DataColumn(label: Text("Scheduled On", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14), fontWeight: FontWeight.bold))),
                    DataColumn(label: Text("Source", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14), fontWeight: FontWeight.bold))),
                  ],
                  rows: controller.interviews.asMap().entries.map((entry) {
                    int index = entry.key;
                    Map<String, String> row = entry.value;

                    return DataRow(cells: [
                      DataCell(Text((index + 1).toString(), style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                      DataCell(Text(row["created"] ?? '', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                      DataCell(Text(row["name"] ?? '', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                      DataCell(Text(row["qualification"] ?? '', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                      DataCell(Text(row["yop"] ?? '', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                      DataCell(Text(row["mobile"] ?? '', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                      DataCell(Text(row["location"] ?? '', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                      DataCell(Text(row["jobRole"] ?? '', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                      DataCell(Text(row["followUps"] ?? '', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                      DataCell(Text(row["scheduledOn"] ?? '', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                      DataCell(Text(row["source"] ?? '', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                    ]);
                  }).toList(),
                ),
              )),
            ),
          ],
        ),
      ),
    );
  }
}
