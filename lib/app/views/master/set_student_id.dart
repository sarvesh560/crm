import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/student_controller.dart' show RegisterStudentController;
import '../../core/extensions.dart';

class StudentIdView extends StatelessWidget {
  final RegisterStudentController controller =
  Get.put(RegisterStudentController());

  StudentIdView({super.key});

  final TextEditingController textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // ✅ Initialize screen util once
    ScreenUtilHelper.init(context);

    textController.text = controller.studentId.value;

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
              radius: ScreenUtilHelper.radius(18),
              backgroundColor: Colors.purple,
              child: Text(
                "A",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: ScreenUtilHelper.fontSize(16),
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
            ElevatedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.person_add, size: ScreenUtilHelper.width(20)),
              label: Text(
                "Add Student",
                style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.lightBlue,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtilHelper.width(16),
                  vertical: ScreenUtilHelper.height(12),
                ),
              ),
            ),
            SizedBox(height: ScreenUtilHelper.height(20)),
            Center(
              child: Text(
                "Set Student ID",
                style: TextStyle(
                  fontSize: ScreenUtilHelper.fontSize(22),
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
            ),
            SizedBox(height: ScreenUtilHelper.height(30)),
            Text(
              "Student ID:",
              style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
            ),
            SizedBox(height: ScreenUtilHelper.height(10)),
            TextField(
              controller: textController,
              style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    ScreenUtilHelper.radius(8),
                  ),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: ScreenUtilHelper.width(12),
                  vertical: ScreenUtilHelper.height(10),
                ),
              ),
            ),
            SizedBox(height: ScreenUtilHelper.height(20)),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  controller.setStudentId(textController.text);
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: ScreenUtilHelper.width(20),
                    vertical: ScreenUtilHelper.height(12),
                  ),
                  textStyle: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                ),
                child: const Text("Set ID"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
