import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/admin_controller.dart';
import '../../core/extensions.dart';

class RegisterAdminView extends StatelessWidget {
  final AdminController controller = Get.put(AdminController());

  RegisterAdminView({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ Initialize ScreenUtilHelper once
    ScreenUtilHelper.init(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Register Admin',
          style: TextStyle(
            fontSize: ScreenUtilHelper.fontSize(18),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(ScreenUtilHelper.width(24)),
          child: Column(
            children: [
              // Top Button
              Align(
                alignment: Alignment.centerLeft,
                child: ElevatedButton.icon(
                  onPressed: () {
                    // Add employee logic
                  },
                  icon: Icon(
                    Icons.person_add,
                    size: ScreenUtilHelper.width(20),
                  ),
                  label: Text(
                    "Add Employee",
                    style: TextStyle(
                      fontSize: ScreenUtilHelper.fontSize(14),
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.lightBlue,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(
                      horizontal: ScreenUtilHelper.width(16),
                      vertical: ScreenUtilHelper.height(10),
                    ),
                  ),
                ),
              ),

              SizedBox(height: ScreenUtilHelper.height(20)),

              Text(
                'Register Admin',
                style: TextStyle(
                  fontSize: ScreenUtilHelper.fontSize(20),
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: ScreenUtilHelper.height(30)),

              Row(
                children: [
                  // Staff Name Dropdown
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Staff Name:",
                          style: TextStyle(
                            fontSize: ScreenUtilHelper.fontSize(14),
                          ),
                        ),
                        SizedBox(height: ScreenUtilHelper.height(8)),
                        Obx(() => DropdownButtonFormField<String>(
                          value: controller.selectedStaff.value.isNotEmpty
                              ? controller.selectedStaff.value
                              : null,
                          hint: Text(
                            "Select...",
                            style: TextStyle(
                              fontSize: ScreenUtilHelper.fontSize(14),
                            ),
                          ),
                          items: ['Admin', 'Manager'].map((role) {
                            return DropdownMenuItem<String>(
                              value: role,
                              child: Text(
                                role,
                                style: TextStyle(
                                  fontSize: ScreenUtilHelper.fontSize(14),
                                ),
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            controller.selectedStaff.value = value ?? '';
                          },
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                          ),
                        )),
                      ],
                    ),
                  ),

                  SizedBox(width: ScreenUtilHelper.width(20)),

                  // Date of Joining
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Date of Joining:",
                          style: TextStyle(
                            fontSize: ScreenUtilHelper.fontSize(14),
                          ),
                        ),
                        SizedBox(height: ScreenUtilHelper.height(8)),
                        TextFormField(
                          controller: controller.dojController,
                          readOnly: true,
                          style: TextStyle(
                            fontSize: ScreenUtilHelper.fontSize(14),
                          ),
                          decoration: InputDecoration(
                            hintText: "dd-mm-yyyy",
                            hintStyle: TextStyle(
                              fontSize: ScreenUtilHelper.fontSize(14),
                            ),
                            suffixIcon: Icon(
                              Icons.calendar_today,
                              size: ScreenUtilHelper.width(20),
                            ),
                            border: const OutlineInputBorder(),
                          ),
                          onTap: () async {
                            DateTime? pickedDate = await showDatePicker(
                              context: context,
                              firstDate: DateTime(2000),
                              lastDate: DateTime(2100),
                              initialDate: DateTime.now(),
                            );
                            if (pickedDate != null) {
                              controller.dojController.text =
                              "${pickedDate.day}-${pickedDate.month}-${pickedDate.year}";
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: ScreenUtilHelper.height(20)),

              // Username & Password
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: controller.usernameController,
                      style: TextStyle(
                        fontSize: ScreenUtilHelper.fontSize(14),
                      ),
                      decoration: const InputDecoration(
                        labelText: "User Name",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  SizedBox(width: ScreenUtilHelper.width(20)),
                  Expanded(
                    child: TextFormField(
                      controller: controller.passwordController,
                      obscureText: true,
                      style: TextStyle(
                        fontSize: ScreenUtilHelper.fontSize(14),
                      ),
                      decoration: const InputDecoration(
                        labelText: "Password",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: ScreenUtilHelper.height(20)),

              // Comments
              TextFormField(
                controller: controller.commentsController,
                maxLines: 3,
                style: TextStyle(
                  fontSize: ScreenUtilHelper.fontSize(14),
                ),
                decoration: const InputDecoration(
                  labelText: "Comments",
                  border: OutlineInputBorder(),
                ),
              ),

              SizedBox(height: ScreenUtilHelper.height(30)),

              // Submit Button
              ElevatedButton(
                onPressed: () {
                  controller.registerAdmin();
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: ScreenUtilHelper.width(40),
                    vertical: ScreenUtilHelper.height(12),
                  ),
                  backgroundColor: Colors.lightBlue,
                  foregroundColor: Colors.white,
                ),
                child: Text(
                  "Submit",
                  style: TextStyle(
                    fontSize: ScreenUtilHelper.fontSize(16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
