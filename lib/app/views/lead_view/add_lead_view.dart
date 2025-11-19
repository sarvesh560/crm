import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../controllers/lead_controller.dart';
import '../../core/extensions.dart';
import '../../models/lead_model.dart';

class AddLeadView extends StatefulWidget {
  @override
  State<AddLeadView> createState() => _AddLeadViewState();
}

class _AddLeadViewState extends State<AddLeadView> {
  final LeadController leadController = Get.put(LeadController());

  final TextEditingController name = TextEditingController();
  final TextEditingController qualification = TextEditingController();
  final TextEditingController year = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController location = TextEditingController();

  String? followUpdate;
  String? detailsSent;
  String? assignedTo;
  String? course;
  String? source;

  DateTime? selectedDate;

  final List<String> followOptions = [
    'First Follow-Up',
    'Second Follow-Up',
    'Interested',
    'Not Interested'
  ];
  final List<String> detailsOptions = ['Yes', 'No'];
  final List<String> staffList = ['Admin', 'Counselor 1', 'Counselor 2'];
  final List<String> courseList = ['Flutter', 'React', 'Python', 'Java'];
  final List<String> sourceList = ['Instagram', 'Facebook', 'Referral', 'Walk-In'];

  @override
  Widget build(BuildContext context) {
    // ✅ Initialize ScreenUtilHelper
    ScreenUtilHelper.init(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Register Leads",
          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(18)),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(ScreenUtilHelper.width(20)),
        child: Column(
          children: [
            // Date Picker + Name
            Row(
              children: [
                Expanded(child: buildDateField()),
                SizedBox(width: ScreenUtilHelper.width(12)),
                Expanded(child: buildTextField(name, "Name")),
              ],
            ),
            SizedBox(height: ScreenUtilHelper.height(12)),

            // Qualification + Year of Passing
            Row(
              children: [
                Expanded(child: buildTextField(qualification, "Qualification")),
                SizedBox(width: ScreenUtilHelper.width(12)),
                Expanded(child: buildTextField(year, "Year Of Passing")),
              ],
            ),
            SizedBox(height: ScreenUtilHelper.height(12)),

            // Phone + Location
            Row(
              children: [
                Expanded(child: buildTextField(phone, "Phone Number")),
                SizedBox(width: ScreenUtilHelper.width(12)),
                Expanded(child: buildTextField(location, "Location")),
              ],
            ),
            SizedBox(height: ScreenUtilHelper.height(12)),

            // Follow Up + Details Sent
            Row(
              children: [
                Expanded(
                  child: buildDropdown(
                    followOptions,
                    followUpdate,
                    "Follow Updates",
                        (val) => setState(() => followUpdate = val),
                  ),
                ),
                SizedBox(width: ScreenUtilHelper.width(12)),
                Expanded(
                  child: buildDropdown(
                    detailsOptions,
                    detailsSent,
                    "Details Sent",
                        (val) => setState(() => detailsSent = val),
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtilHelper.height(12)),

            // Assigned To + Course
            Row(
              children: [
                Expanded(
                  child: buildDropdown(
                    staffList,
                    assignedTo,
                    "Assigned To",
                        (val) => setState(() => assignedTo = val),
                  ),
                ),
                SizedBox(width: ScreenUtilHelper.width(12)),
                Expanded(
                  child: buildDropdown(
                    courseList,
                    course,
                    "Course",
                        (val) => setState(() => course = val),
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtilHelper.height(12)),

            // Source
            Row(
              children: [
                Expanded(
                  child: buildDropdown(
                    sourceList,
                    source,
                    "Source",
                        (val) => setState(() => source = val),
                  ),
                ),
                SizedBox(width: ScreenUtilHelper.width(12)),
                Expanded(child: SizedBox()), // layout balance
              ],
            ),
            SizedBox(height: ScreenUtilHelper.height(25)),

            // Submit Button
            ElevatedButton(
              onPressed: () {
                if (name.text.isEmpty || phone.text.isEmpty || course == null) {
                  Get.snackbar("Error", "Please fill required fields");
                  return;
                }

                final lead = LeadModel(
                  id: '',
                  name: name.text,
                  qualification: qualification.text,
                  yearOfPassing: year.text,
                  phone: phone.text,
                  location: location.text,
                  course: course ?? '',
                  source: source ?? '',
                  followUp: followUpdate ?? '',
                  assignedTo: assignedTo ?? '',
                  detailsSent: detailsSent ?? '',
                  createdAt: selectedDate ?? DateTime.now(),
                );

                leadController.addLead(lead);
                Get.back();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtilHelper.width(30),
                  vertical: ScreenUtilHelper.height(12),
                ),
              ),
              child: Text(
                "Submit",
                style: TextStyle(fontSize: ScreenUtilHelper.fontSize(16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTextField(TextEditingController controller, String label) {
    return TextField(
      controller: controller,
      style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(8)),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: ScreenUtilHelper.width(12),
          vertical: ScreenUtilHelper.height(10),
        ),
      ),
    );
  }

  Widget buildDropdown(
      List<String> items,
      String? value,
      String label,
      ValueChanged<String?> onChanged,
      ) {
    return DropdownButtonFormField<String>(
      isExpanded: true,
      value: value,
      items: items
          .map((e) => DropdownMenuItem(
        value: e,
        child: Text(
          e,
          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
        ),
      ))
          .toList(),
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(8)),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: ScreenUtilHelper.width(12),
          vertical: ScreenUtilHelper.height(10),
        ),
      ),
    );
  }

  Widget buildDateField() {
    return InkWell(
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: selectedDate ?? DateTime.now(),
          firstDate: DateTime(2000),
          lastDate: DateTime(2100),
        );
        if (picked != null) {
          setState(() => selectedDate = picked);
        }
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: "Date",
          labelStyle: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(8)),
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: ScreenUtilHelper.width(12),
            vertical: ScreenUtilHelper.height(10),
          ),
        ),
        child: Text(
          selectedDate == null
              ? 'dd-mm-yyyy'
              : DateFormat('dd-MM-yyyy').format(selectedDate!),
          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
        ),
      ),
    );
  }
}
