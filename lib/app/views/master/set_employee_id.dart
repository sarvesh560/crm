import 'package:crm/app/views/employee_view/employee_register_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/employee_controller.dart';
import '../../core/extensions.dart';

class SetEmployeeIdView extends StatelessWidget {
  final TextEditingController idController = TextEditingController();
  final EmployeeController employeeController = Get.put(EmployeeController());

  SetEmployeeIdView({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ initialize helper once
    ScreenUtilHelper.init(context);

    final isMobile = MediaQuery.of(context).size.width < 600;
    final labelWidth = isMobile
        ? ScreenUtilHelper.width(100)
        : ScreenUtilHelper.width(150);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Set Student ID",
          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(18)),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.5,
        actions: [
          IconButton(icon: const Icon(Icons.mail_outline), onPressed: () {}),
          IconButton(icon: const Icon(Icons.fullscreen), onPressed: () {}),
          Padding(
            padding: EdgeInsets.only(right: ScreenUtilHelper.width(12)),
            child: CircleAvatar(
              radius: ScreenUtilHelper.radius(16),
              backgroundColor: Colors.purple,
              child: Text(
                "A",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: ScreenUtilHelper.fontSize(14),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(ScreenUtilHelper.width(20)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.lightBlue,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(
                    horizontal: ScreenUtilHelper.width(16),
                    vertical: ScreenUtilHelper.height(10),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(ScreenUtilHelper.radius(8)),
                  ),
                ),
                icon: Icon(Icons.person_add,
                    size: ScreenUtilHelper.fontSize(18)),
                label: Text(
                  "Add Employee",
                  style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                ),
                onPressed: () {
                  Get.to(() => EmployeeRegisterScreen());
                },
              ),
            ),
            SizedBox(height: ScreenUtilHelper.height(30)),

            /// Aligned Employee ID field
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: labelWidth,
                  child: Text(
                    "Employee ID",
                    style: TextStyle(
                      fontSize: ScreenUtilHelper.fontSize(16),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(width: ScreenUtilHelper.width(10)),
                Expanded(
                  child: TextFormField(
                    controller: idController,
                    style:
                    TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                    decoration: InputDecoration(
                      hintText: "Enter Employee ID",
                      hintStyle:
                      TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                      border: OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(ScreenUtilHelper.radius(8)),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtilHelper.height(30)),

            /// Set ID Button
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: ScreenUtilHelper.width(24),
                    vertical: ScreenUtilHelper.height(12),
                  ),
                  textStyle:
                  TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(ScreenUtilHelper.radius(8)),
                  ),
                ),
                onPressed: () {
                  if (idController.text.isNotEmpty) {
                    employeeController.textControllers["employeeId"]!.text =
                        idController.text;
                    Get.to(() => EmployeeRegisterScreen());
                  } else {
                    Get.snackbar("Error", "Please enter an Employee ID");
                  }
                },
                child: Text("Set ID"),
              ),
            )
          ],
        ),
      ),
    );
  }
}
