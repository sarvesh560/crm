import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/lead_controller.dart';
import '../../../models/lead_model.dart';

class LeadTable extends StatelessWidget {
  final LeadController leadController;

  const LeadTable({Key? key, required this.leadController}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (leadController.leads.isEmpty) {
        return Center(child: Text("No leads available."));
      }

      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          columnSpacing: 16,
          columns: const [
            DataColumn(label: Text('#')),
            DataColumn(label: Text('Name')),
            DataColumn(label: Text('Phone')),
            DataColumn(label: Text('Course')),
            DataColumn(label: Text('Location')),
            DataColumn(label: Text('Qualification')),
            DataColumn(label: Text('YOP')),
            DataColumn(label: Text('Source')),
            DataColumn(label: Text('Follow-Up')),
            DataColumn(label: Text('Assigned To')),
            DataColumn(label: Text('Details Sent')),
            DataColumn(label: Text('Created')),
            DataColumn(label: Text('Actions')),
          ],
          rows: List<DataRow>.generate(
            leadController.leads.length,
                (index) {
              LeadModel lead = leadController.leads[index];
              return DataRow(
                cells: [
                  DataCell(Text('${index + 1}')),
                  DataCell(Text(lead.name)),
                  DataCell(Text(lead.phone)),
                  DataCell(Text(lead.course)),
                  DataCell(Text(lead.location)),
                  DataCell(Text(lead.qualification)),
                  DataCell(Text(lead.yearOfPassing)),
                  DataCell(Text(lead.source)),
                  DataCell(Text(lead.followUp)),
                  DataCell(Text(lead.assignedTo)),
                  DataCell(Text(lead.detailsSent)),
                  DataCell(Text(lead.createdAt.toLocal().toString().split(' ')[0])),
                  DataCell(
                    IconButton(
                      icon: Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        leadController.deleteLead(lead.id);
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      );
    });
  }
}
