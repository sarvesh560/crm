import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/interview_controller.dart';
import '../../core/extensions.dart';

class InterviewRegister extends StatelessWidget {
  final InterviewController controller = Get.put(InterviewController());

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context);
    final isMobile = ScreenUtilHelper.screenWidth < 600;

    Widget buildField({required String label, required Widget child}) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: ScreenUtilHelper.fontSize(13),
            ),
          ),
          SizedBox(height: ScreenUtilHelper.height(6)),
          Container(
            height: ScreenUtilHelper.height(42),
            padding: EdgeInsets.symmetric(horizontal: ScreenUtilHelper.width(12)),
            margin: EdgeInsets.only(bottom: ScreenUtilHelper.height(16)),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(5)),
            ),
            child: child,
          ),
        ],
      );
    }

    Widget buildRow(Widget left, Widget right) {
      return isMobile
          ? Column(children: [left, right])
          : Row(
        children: [
          Expanded(child: left),
          SizedBox(width: ScreenUtilHelper.width(10)),
          Expanded(child: right),
        ],
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(title: const Text('Register Student')),
      body: Form(
        key: controller.formKey,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(ScreenUtilHelper.width(16)),
          child: Column(
            children: [
              buildRow(
                buildField(
                  label: "Interviewee Name",
                  child: TextFormField(
                    controller: controller.nameController,
                    decoration: const InputDecoration(border: InputBorder.none, isDense: true),
                    validator: (val) => val!.isEmpty ? 'Required' : null,
                  ),
                ),
                buildField(
                  label: "Interview Date",
                  child: Obx(() => TextFormField(
                    readOnly: true,
                    onTap: () => controller.pickInterviewDate(context),
                    controller: TextEditingController(
                      text: controller.interviewDate.value?.toString().split(' ')[0] ?? '',
                    ),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      suffixIcon: Icon(Icons.calendar_today, size: 18),
                      isDense: true,
                    ),
                  )),
                ),
              ),
              buildRow(
                buildField(
                  label: "Email",
                  child: TextFormField(
                    controller: controller.emailController,
                    decoration: const InputDecoration(border: InputBorder.none, isDense: true),
                  ),
                ),
                buildField(
                  label: "Phone Number",
                  child: TextFormField(
                    controller: controller.phoneController,
                    decoration: const InputDecoration(border: InputBorder.none, isDense: true),
                  ),
                ),
              ),
              buildRow(
                buildField(
                  label: "Qualification",
                  child: TextFormField(
                    controller: controller.qualificationController,
                    decoration: const InputDecoration(border: InputBorder.none, isDense: true),
                  ),
                ),
                buildField(
                  label: "Year of Passing",
                  child: TextFormField(
                    controller: controller.yearController,
                    decoration: const InputDecoration(border: InputBorder.none, isDense: true),
                  ),
                ),
              ),
              buildRow(
                buildField(
                  label: "Location",
                  child: TextFormField(
                    controller: controller.locationController,
                    decoration: const InputDecoration(border: InputBorder.none, isDense: true),
                  ),
                ),
                buildField(
                  label: "Follow Up Dates",
                  child: Obx(() => DropdownButtonFormField<String>(
                    value: controller.selectedFollowUpDate.value.isEmpty
                        ? null
                        : controller.selectedFollowUpDate.value,
                    onChanged: (val) => controller.selectedFollowUpDate.value = val ?? '',
                    items: controller.followUpDates
                        .map((date) => DropdownMenuItem(value: date, child: Text(date)))
                        .toList(),
                    decoration: const InputDecoration(border: InputBorder.none, isDense: true),
                  )),
                ),
              ),
              buildRow(
                buildField(
                  label: "Scheduled Date",
                  child: Obx(() => TextFormField(
                    readOnly: true,
                    onTap: () => controller.pickScheduledDate(context),
                    controller: TextEditingController(
                      text: controller.scheduledDate.value?.toString().split(' ')[0] ?? '',
                    ),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      suffixIcon: Icon(Icons.calendar_today, size: 18),
                      isDense: true,
                    ),
                  )),
                ),
                buildField(
                  label: "Job Role",
                  child: TextFormField(
                    controller: controller.jobRoleController,
                    decoration: const InputDecoration(border: InputBorder.none, isDense: true),
                  ),
                ),
              ),
              buildRow(
                buildField(
                  label: "Source",
                  child: TextFormField(
                    controller: controller.sourceController,
                    decoration: const InputDecoration(border: InputBorder.none, isDense: true),
                  ),
                ),
                buildField(
                  label: "Upload Image",
                  child: Row(
                    children: [
                      ElevatedButton(
                        onPressed: controller.pickImage,
                        child: const Text("Choose File"),
                      ),
                      SizedBox(width: ScreenUtilHelper.width(10)),
                      Obx(() => Expanded(
                        child: Text(
                          controller.selectedImageName.value,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)),
                        ),
                      )),
                    ],
                  ),
                ),
              ),
              SizedBox(height: ScreenUtilHelper.height(20)),
              Align(
                alignment: Alignment.center,
                child: ElevatedButton(
                  onPressed: controller.submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: EdgeInsets.symmetric(
                      horizontal: ScreenUtilHelper.width(30),
                      vertical: ScreenUtilHelper.height(12),
                    ),
                  ),
                  child: const Text("Submit"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
