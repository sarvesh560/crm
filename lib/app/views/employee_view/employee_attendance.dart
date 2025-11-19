import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/attendance_controller.dart';
import '../../core/extensions.dart';

class AttendanceView extends StatelessWidget {
  final AttendanceController controller = Get.put(AttendanceController());

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context); // Initialize here

    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Register Employee Attendance"),
        actions: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: ScreenUtilHelper.width(16)),
            child: const Icon(Icons.account_circle),
          )
        ],
        backgroundColor: Colors.white,
        elevation: 1,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(ScreenUtilHelper.scaleAll(24)),
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: ScreenUtilHelper.width(900)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: ScreenUtilHelper.width(16),
                  runSpacing: ScreenUtilHelper.height(16),
                  children: [
                    SizedBox(
                      width: width > 600 ? ScreenUtilHelper.width(400) : double.infinity,
                      child: DropdownButtonFormField<String>(
                        decoration: const InputDecoration(
                          labelText: 'Select Employee',
                          border: OutlineInputBorder(),
                        ),
                        items: ['Emp001', 'Emp002']
                            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                            .toList(),
                        onChanged: (value) => controller.selectedEmployeeId.value = value ?? '',
                      ),
                    ),
                    SizedBox(
                      width: width > 600 ? ScreenUtilHelper.width(400) : double.infinity,
                      child: DropdownButtonFormField<String>(
                        decoration: const InputDecoration(
                          labelText: 'Status Work',
                          border: OutlineInputBorder(),
                        ),
                        items: ['Present', 'Absent', 'Leave']
                            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                            .toList(),
                        onChanged: (value) => controller.selectedStatus.value = value ?? '',
                      ),
                    ),
                  ],
                ),
                SizedBox(height: ScreenUtilHelper.height(24)),
                Wrap(
                  spacing: ScreenUtilHelper.width(24),
                  runSpacing: ScreenUtilHelper.height(16),
                  children: [
                    buildRadioGroup(
                      title: 'Permission',
                      groupValue: controller.permission.value,
                      onChanged: (v) => controller.permission.value = v!,
                    ),
                    buildRadioGroup(
                      title: 'Leave',
                      groupValue: controller.leave.value,
                      onChanged: (v) => controller.leave.value = v!,
                    ),
                  ],
                ),
                SizedBox(height: ScreenUtilHelper.height(24)),
                Wrap(
                  spacing: ScreenUtilHelper.width(16),
                  runSpacing: ScreenUtilHelper.height(16),
                  children: [
                    buildDateField(
                      context: context,
                      label: 'In Date',
                      onTap: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2023),
                          lastDate: DateTime(2100),
                        );
                        if (picked != null) controller.inDate.value = picked;
                      },
                      value: controller.inDate.value,
                    ),
                    buildTimeField(
                      label: 'In Time',
                      onChanged: (v) => controller.inTime.value = v,
                    ),
                  ],
                ),
                SizedBox(height: ScreenUtilHelper.height(16)),
                Wrap(
                  spacing: ScreenUtilHelper.width(16),
                  runSpacing: ScreenUtilHelper.height(16),
                  children: [
                    buildDateField(
                      context: context,
                      label: 'Out Date',
                      onTap: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2023),
                          lastDate: DateTime(2100),
                        );
                        if (picked != null) controller.outDate.value = picked;
                      },
                      value: controller.outDate.value,
                    ),
                    buildTimeField(
                      label: 'Out Time',
                      onChanged: (v) => controller.outTime.value = v,
                    ),
                  ],
                ),
                SizedBox(height: ScreenUtilHelper.height(16)),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Comments',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 3,
                  onChanged: (val) => controller.comments.value = val,
                ),
                SizedBox(height: ScreenUtilHelper.height(24)),
                Center(
                  child: ElevatedButton(
                    onPressed: () async {
                      await controller.addAttendance();
                      Get.snackbar(
                        "Success",
                        "Attendance submitted successfully",
                        snackPosition: SnackPosition.BOTTOM,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        horizontal: ScreenUtilHelper.width(32),
                        vertical: ScreenUtilHelper.height(16),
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
        ),
      ),
    );
  }

  Widget buildRadioGroup({
    required String title,
    required bool groupValue,
    required ValueChanged<bool?> onChanged,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text("$title: "),
        Radio(value: true, groupValue: groupValue, onChanged: onChanged),
        const Text("Yes"),
        Radio(value: false, groupValue: groupValue, onChanged: onChanged),
        const Text("No"),
      ],
    );
  }

  Widget buildDateField({
    required BuildContext context,
    required String label,
    required VoidCallback onTap,
    required DateTime? value,
  }) {
    return SizedBox(
      width: ScreenUtilHelper.width(400),
      child: TextFormField(
        readOnly: true,
        onTap: onTap,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          suffixIcon: const Icon(Icons.calendar_today),
        ),
        controller: TextEditingController(
          text: value != null ? "${value.day}-${value.month}-${value.year}" : '',
        ),
      ),
    );
  }

  Widget buildTimeField({
    required String label,
    required ValueChanged<String> onChanged,
  }) {
    return SizedBox(
      width: ScreenUtilHelper.width(400),
      child: TextFormField(
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          suffixIcon: const Icon(Icons.access_time),
        ),
        onChanged: onChanged,
      ),
    );
  }
}
