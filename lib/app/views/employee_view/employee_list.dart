import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/employee_controller.dart';
import '../../core/extensions.dart';
import 'employee_edit_screen.dart';

class EmployeeListScreen extends StatelessWidget {
  final controller = Get.put(EmployeeController());

  EmployeeListScreen({super.key});

  final searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context); // Initialize ScreenUtilHelper

    return Scaffold(
      appBar: AppBar(title: const Text("Manage Employees")),
      body: Padding(
        padding: EdgeInsets.all(ScreenUtilHelper.scaleAll(16)),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    "Employee List",
                    style: TextStyle(
                      fontSize: ScreenUtilHelper.fontSize(20),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(
                  width: ScreenUtilHelper.width(200),
                  child: TextField(
                    controller: searchController,
                    decoration: InputDecoration(
                      hintText: "Search by name...",
                      prefixIcon: const Icon(Icons.search),
                      border: const OutlineInputBorder(),
                    ),
                    onChanged: (value) {
                      controller.getAllEmployees(); // or add filter logic
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtilHelper.height(20)),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }

                final employees = controller.employeeList;

                if (employees.isEmpty) {
                  return const Center(child: Text("No employees found."));
                }

                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    headingRowColor: MaterialStateProperty.all(Colors.grey[200]),
                    columns: [
                      DataColumn(label: Text("S.No", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)))),
                      DataColumn(label: Text("ID", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)))),
                      DataColumn(label: Text("Name", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)))),
                      DataColumn(label: Text("Email", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)))),
                      DataColumn(label: Text("Contact", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)))),
                      DataColumn(label: Text("Designation", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)))),
                      DataColumn(label: Text("DOJ", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)))),
                      DataColumn(label: Text("Actions", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)))),
                    ],
                    rows: List.generate(employees.length, (index) {
                      final emp = employees[index];
                      return DataRow(cells: [
                        DataCell(Text((index + 1).toString(), style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)))),
                        DataCell(Text(emp.employeeId, style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)))),
                        DataCell(Text("${emp.firstName} ${emp.lastName}", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)))),
                        DataCell(Text(emp.email ?? '', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)))),
                        DataCell(Text(emp.contactNumber ?? '', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)))),
                        DataCell(Text(emp.designation ?? '', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)))),
                        DataCell(Text(emp.joiningDate ?? '', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)))),
                        DataCell(Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () {
                                Get.to(() => EditEmployeeScreen(employee: emp));
                              },
                              iconSize: ScreenUtilHelper.scaleAll(20),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _confirmDelete(context, emp.employeeId),
                              iconSize: ScreenUtilHelper.scaleAll(20),
                            ),
                          ],
                        )),
                      ]);
                    }),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context, String employeeId) {
    Get.defaultDialog(
      title: "Delete Employee",
      middleText: "Are you sure you want to delete this employee?",
      textCancel: "Cancel",
      textConfirm: "Delete",
      confirmTextColor: Colors.white,
      onConfirm: () {
        controller.deleteEmployee(employeeId);
        Get.back();
      },
    );
  }
}
