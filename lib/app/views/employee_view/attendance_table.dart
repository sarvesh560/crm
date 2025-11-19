import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/attendance_controller.dart';
import '../../core/extensions.dart';

class EmployeeAttendanceTable extends StatelessWidget {
  final AttendanceController controller = Get.find();

  EmployeeAttendanceTable({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context); // ✅ Initialize screen util

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Employee Attendance Table',
          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(18)),
        ),
      ),
      body: Obx(() {
        if (controller.attendanceList.isEmpty) {
          return Center(
            child: Text(
              'No attendance records available',
              style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
            ),
          );
        }

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.all(ScreenUtilHelper.width(12)),
          child: DataTable(
            columnSpacing: ScreenUtilHelper.width(24),
            columns: [
              _buildColumn('Employee ID'),
              _buildColumn('Status'),
              _buildColumn('Permission'),
              _buildColumn('Leave'),
              _buildColumn('On-Date'),
              _buildColumn('On-Time'),
              _buildColumn('Relieve-Date'),
              _buildColumn('Relieve-Time'),
              _buildColumn('Comments'),
              _buildColumn('Actions'),
            ],
            rows: controller.attendanceList.map((e) {
              return DataRow(cells: [
                DataCell(_dataText(e.employeeId)),
                DataCell(_dataText(e.statusWork)),
                DataCell(_dataText(e.permission ? 'Yes' : 'No')),
                DataCell(_dataText(e.leave ? 'Yes' : 'No')),
                DataCell(_dataText(_formatDate(e.inDate))),
                DataCell(_dataText(e.inTime)),
                DataCell(_dataText(_formatDate(e.outDate))),
                DataCell(_dataText(e.outTime)),
                DataCell(_dataText(e.comments)),
                DataCell(Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.edit, size: ScreenUtilHelper.fontSize(18)),
                      onPressed: () {
                        // TODO: Add edit functionality
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.delete, size: ScreenUtilHelper.fontSize(18)),
                      onPressed: () {
                        controller.deleteAttendance(e.id);
                      },
                    ),
                  ],
                )),
              ]);
            }).toList(),
          ),
        );
      }),
    );
  }

  /// Builds a column with consistent font size
  DataColumn _buildColumn(String label) {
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

  /// Consistent text cell formatting
  Widget _dataText(String value) {
    return Text(
      value,
      style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)),
    );
  }

  /// Formats date to dd/mm/yyyy
  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
