import 'package:crm/app/views/student_view/student_edit_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/student_controller.dart';
import '../../core/extensions.dart';

class StudentListScreen extends StatelessWidget {
  final controller = Get.put(RegisterStudentController());

  StudentListScreen({super.key});

  final searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // ✅ Initialize screen util
    ScreenUtilHelper.init(context);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (controller.students.isEmpty) {
        controller.fetchAllStudents();
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Manage Students",
          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(18)),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(ScreenUtilHelper.width(16)),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    "Student List",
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
                      hintStyle:
                      TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                      prefixIcon: const Icon(Icons.search),
                      border: const OutlineInputBorder(),
                    ),
                    onChanged: (value) {
                      // Optional: Add filtering logic here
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

                final students = controller.students;

                if (students.isEmpty) {
                  return Center(
                    child: Text(
                      "No students found.",
                      style: TextStyle(
                          fontSize: ScreenUtilHelper.fontSize(16),
                          fontWeight: FontWeight.w500),
                    ),
                  );
                }

                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    headingRowColor:
                    MaterialStateProperty.all(Colors.grey[200]),
                    columns: [
                      DataColumn(
                          label: Text("S.No",
                              style: TextStyle(
                                  fontSize: ScreenUtilHelper.fontSize(14)))),
                      DataColumn(
                          label: Text("ID",
                              style: TextStyle(
                                  fontSize: ScreenUtilHelper.fontSize(14)))),
                      DataColumn(
                          label: Text("Name",
                              style: TextStyle(
                                  fontSize: ScreenUtilHelper.fontSize(14)))),
                      DataColumn(
                          label: Text("Email",
                              style: TextStyle(
                                  fontSize: ScreenUtilHelper.fontSize(14)))),
                      DataColumn(
                          label: Text("Contact",
                              style: TextStyle(
                                  fontSize: ScreenUtilHelper.fontSize(14)))),
                      DataColumn(
                          label: Text("Mentor",
                              style: TextStyle(
                                  fontSize: ScreenUtilHelper.fontSize(14)))),
                      DataColumn(
                          label: Text("DOJ",
                              style: TextStyle(
                                  fontSize: ScreenUtilHelper.fontSize(14)))),
                      DataColumn(
                          label: Text("Due",
                              style: TextStyle(
                                  fontSize: ScreenUtilHelper.fontSize(14)))),
                      DataColumn(
                          label: Text("Actions",
                              style: TextStyle(
                                  fontSize: ScreenUtilHelper.fontSize(14)))),
                    ],
                    rows: List.generate(students.length, (index) {
                      final s = students[index];
                      return DataRow(cells: [
                        DataCell(Text(
                          (index + 1).toString(),
                          style: TextStyle(
                              fontSize: ScreenUtilHelper.fontSize(13)),
                        )),
                        DataCell(Text(
                          s.studentId,
                          style: TextStyle(
                              fontSize: ScreenUtilHelper.fontSize(13)),
                        )),
                        DataCell(Text(
                          "${s.firstName} ${s.lastName}",
                          style: TextStyle(
                              fontSize: ScreenUtilHelper.fontSize(13)),
                        )),
                        DataCell(Text(
                          s.email ?? "",
                          style: TextStyle(
                              fontSize: ScreenUtilHelper.fontSize(13)),
                        )),
                        DataCell(Text(
                          s.contactNumber ?? "",
                          style: TextStyle(
                              fontSize: ScreenUtilHelper.fontSize(13)),
                        )),
                        DataCell(Text(
                          s.mentor ?? "",
                          style: TextStyle(
                              fontSize: ScreenUtilHelper.fontSize(13)),
                        )),
                        DataCell(Text(
                          s.dateOfJoining ?? "",
                          style: TextStyle(
                              fontSize: ScreenUtilHelper.fontSize(13)),
                        )),
                        DataCell(Text(
                          s.remainingAmount ?? "",
                          style: TextStyle(
                              fontSize: ScreenUtilHelper.fontSize(13)),
                        )),
                        DataCell(Row(
                          children: [
                            IconButton(
                              icon: Icon(Icons.edit,
                                  color: Colors.blue,
                                  size: ScreenUtilHelper.width(20)),
                              onPressed: () {
                                Get.to(() => EditStudentScreen(student: s));
                              },
                            ),
                            IconButton(
                              icon: Icon(Icons.delete,
                                  color: Colors.red,
                                  size: ScreenUtilHelper.width(20)),
                              onPressed: () =>
                                  _confirmDelete(context, s.studentId),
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

  void _confirmDelete(BuildContext context, String studentId) {
    Get.defaultDialog(
      title: "Delete Student",
      middleText: "Are you sure you want to delete this student?",
      textCancel: "Cancel",
      textConfirm: "Delete",
      confirmTextColor: Colors.white,
      onConfirm: () {
        controller.deleteStudent(studentId);
        Get.back();
      },
    );
  }
}
