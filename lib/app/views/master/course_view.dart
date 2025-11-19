import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/course_controller.dart';
import '../../core/extensions.dart';

class CoursePlanView extends StatelessWidget {
  final CourseController controller = Get.put(CourseController());

  CoursePlanView({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context); // ✅ initialize scaling

    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      appBar: AppBar(
        title: Text(
          'Plan Course Offering',
          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(18)),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: Padding(
        padding: EdgeInsets.all(ScreenUtilHelper.width(16)),
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.lightBlue,
                  padding: EdgeInsets.symmetric(
                    horizontal: ScreenUtilHelper.width(12),
                    vertical: ScreenUtilHelper.height(8),
                  ),
                  textStyle: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                ),
                icon: Icon(Icons.person_add, size: ScreenUtilHelper.fontSize(18)),
                label: Text("Add Student", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14))),
                onPressed: () {},
              ),
            ),
            SizedBox(height: ScreenUtilHelper.height(10)),
            Text(
              "Plan your courses and their prices",
              style: TextStyle(
                color: Colors.grey,
                fontSize: ScreenUtilHelper.fontSize(14),
              ),
            ),
            SizedBox(height: ScreenUtilHelper.height(20)),
            Obx(() => Column(
              children: List.generate(controller.courseList.length, (index) {
                final course = controller.courseList[index];
                final nameController =
                TextEditingController(text: course.courseName);
                final priceController =
                TextEditingController(text: course.price.toString());

                return Card(
                  margin: EdgeInsets.symmetric(
                    vertical: ScreenUtilHelper.height(8),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(10)),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(ScreenUtilHelper.width(12)),
                    child: Column(
                      children: [
                        TextFormField(
                          controller: nameController,
                          decoration: InputDecoration(
                            labelText: 'Course Name',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(8)),
                            ),
                          ),
                          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                          onChanged: (value) {
                            controller.updateCourse(
                              index,
                              value,
                              double.tryParse(priceController.text) ?? 0.0,
                            );
                          },
                        ),
                        SizedBox(height: ScreenUtilHelper.height(10)),
                        TextFormField(
                          controller: priceController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: 'Price',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(8)),
                            ),
                          ),
                          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                          onChanged: (value) {
                            controller.updateCourse(
                              index,
                              nameController.text,
                              double.tryParse(value) ?? 0.0,
                            );
                          },
                        ),
                        SizedBox(height: ScreenUtilHelper.height(10)),
                        Align(
                          alignment: Alignment.centerRight,
                          child: IconButton(
                            icon: Icon(
                              Icons.delete,
                              color: Colors.red,
                              size: ScreenUtilHelper.fontSize(20),
                            ),
                            onPressed: () {
                              controller.removeCourse(index);
                            },
                          ),
                        )
                      ],
                    ),
                  ),
                );
              }),
            )),
            SizedBox(height: ScreenUtilHelper.height(20)),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtilHelper.width(20),
                  vertical: ScreenUtilHelper.height(12),
                ),
                textStyle: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
              ),
              onPressed: controller.addCourse,
              child: Text("Add Field"),
            ),
          ],
        ),
      ),
    );
  }
}
