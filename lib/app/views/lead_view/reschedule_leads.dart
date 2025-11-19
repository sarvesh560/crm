import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/lead_controller.dart';
import '../../core/extensions.dart';
import '../../models/lead_model.dart';

class RescheduleView extends StatefulWidget {
  final LeadModel lead;

  const RescheduleView({super.key, required this.lead});

  @override
  State<RescheduleView> createState() => _RescheduleViewState();
}

class _RescheduleViewState extends State<RescheduleView> {
  final LeadController leadController = Get.find();

  DateTime? selectedDate;

  @override
  void initState() {
    super.initState();
    selectedDate = widget.lead.rescheduleDate ?? DateTime.now();
  }

  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  void saveDate() async {
    if (selectedDate != null) {
      await leadController.updateRescheduleDate(widget.lead.id, selectedDate!);
      Get.back(); // Close the screen
    } else {
      Get.snackbar('Error', 'Please select a date');
    }
  }

  @override
  Widget build(BuildContext context) {
    // ✅ Initialize ScreenUtilHelper once with context
    ScreenUtilHelper.init(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Reschedule Follow-up',
          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(18)),
        ),
        leading: IconButton(
          icon: Icon(Icons.close, size: ScreenUtilHelper.width(22)),
          onPressed: () => Get.back(),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(ScreenUtilHelper.width(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Current Reschedule Date:',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontSize: ScreenUtilHelper.fontSize(16),
              ),
            ),
            SizedBox(height: ScreenUtilHelper.height(8)),
            Text(
              widget.lead.rescheduleDate != null
                  ? widget.lead.rescheduleDate!.toLocal().toString().split(' ')[0]
                  : 'None',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontSize: ScreenUtilHelper.fontSize(14),
              ),
            ),
            SizedBox(height: ScreenUtilHelper.height(24)),
            Text(
              'Select New Date:',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontSize: ScreenUtilHelper.fontSize(16),
              ),
            ),
            SizedBox(height: ScreenUtilHelper.height(8)),
            OutlinedButton.icon(
              icon: Icon(
                Icons.calendar_today,
                size: ScreenUtilHelper.width(18),
              ),
              label: Text(
                selectedDate != null
                    ? selectedDate!.toLocal().toString().split(' ')[0]
                    : 'Pick a date',
                style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
              ),
              onPressed: pickDate,
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: ScreenUtilHelper.height(48),
              child: ElevatedButton(
                onPressed: saveDate,
                child: Text(
                  'Save',
                  style: TextStyle(fontSize: ScreenUtilHelper.fontSize(16)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
