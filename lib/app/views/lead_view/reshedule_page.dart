import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../controllers/lead_controller.dart';
import '../../core/extensions.dart';

class RescheduleLeadsView extends StatelessWidget {
  final LeadController leadController = Get.put(LeadController());

  final DateFormat formatter = DateFormat('dd-MM-yyyy');

  @override
  Widget build(BuildContext context) {
    // ✅ Initialize ScreenUtilHelper here
    ScreenUtilHelper.init(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Rescheduled Leads',
          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(18)),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.5,
      ),
      body: Obx(() {
        final rescheduledLeads = leadController.rescheduledLeads;

        if (rescheduledLeads.isEmpty) {
          return Center(
            child: Text(
              "No Rescheduled Leads",
              style: TextStyle(fontSize: ScreenUtilHelper.fontSize(16)),
            ),
          );
        }

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            headingRowColor: MaterialStateProperty.all(Colors.grey[200]),
            columnSpacing: ScreenUtilHelper.width(16),
            headingTextStyle: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: ScreenUtilHelper.fontSize(14),
            ),
            dataTextStyle: TextStyle(
              fontSize: ScreenUtilHelper.fontSize(13),
            ),
            columns: const [
              DataColumn(label: Text('#')),
              DataColumn(label: Text('Created')),
              DataColumn(label: Text('Name')),
              DataColumn(label: Text('Qualif')),
              DataColumn(label: Text('YOP')),
              DataColumn(label: Text('Mobile')),
              DataColumn(label: Text('Location')),
              DataColumn(label: Text('Course')),
              DataColumn(label: Text('FollowUp')),
              DataColumn(label: Text('Sent')),
              DataColumn(label: Text('Resched')),
              DataColumn(label: Text('Assignee')),
              DataColumn(label: Text('Source')),
              DataColumn(label: Text('Edit')),
            ],
            rows: List.generate(rescheduledLeads.length, (index) {
              final lead = rescheduledLeads[index];
              return DataRow(cells: [
                DataCell(Text('${index + 1}')),
                DataCell(Text(formatter.format(lead.createdAt))),
                DataCell(Text(lead.name)),
                DataCell(Text(lead.qualification)),
                DataCell(Text(lead.yearOfPassing)),
                DataCell(Text(lead.phone)),
                DataCell(Text(lead.location)),
                DataCell(Text(lead.course)),
                DataCell(Text(lead.followUp)),
                DataCell(Text(lead.detailsSent.isNotEmpty ? 'Yes' : 'No')),
                DataCell(Text(
                  lead.rescheduleDate != null
                      ? formatter.format(lead.rescheduleDate!)
                      : '-',
                )),
                DataCell(Text(lead.assignedTo)),
                DataCell(Text(lead.source)),
                DataCell(
                  IconButton(
                    icon: Icon(
                      Icons.edit,
                      color: Colors.blue,
                      size: ScreenUtilHelper.width(20),
                    ),
                    onPressed: () {
                      // Add your edit logic here
                    },
                  ),
                ),
              ]);
            }),
          ),
        );
      }),
    );
  }
}
