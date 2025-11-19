import 'package:crm/app/views/lead_view/reschedule_leads.dart';
import 'package:crm/app/views/lead_view/reshedule_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../controllers/lead_controller.dart';
import '../../core/extensions.dart';
import 'add_lead_view.dart';

class ManageLeadsView extends StatefulWidget {
  @override
  _ManageLeadsViewState createState() => _ManageLeadsViewState();
}

class _ManageLeadsViewState extends State<ManageLeadsView> {
  final LeadController leadController = Get.put(LeadController());

  DateTime? startDate;
  DateTime? endDate;

  @override
  void initState() {
    super.initState();
    leadController.fetchLeads(); // Initial load
  }

  void filterByDateRange(DateTime? start, DateTime? end) {
    leadController.filterLeadsByDate(start, end);
  }

  Future<void> pickDate({required bool isStart}) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2022),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          startDate = picked;
        } else {
          endDate = picked;
        }
        filterByDateRange(startDate, endDate);
      });
    }
  }

  Widget buildDatePickerField(String label, DateTime? date, bool isStart) {
    return Expanded(
      child: InkWell(
        onTap: () => pickDate(isStart: isStart),
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: label,
            border: OutlineInputBorder(),
            contentPadding: EdgeInsets.symmetric(
              horizontal: ScreenUtilHelper.width(12),
              vertical: ScreenUtilHelper.height(10),
            ),
          ),
          child: Text(
            date == null ? 'Pick $label' : DateFormat('dd-MM-yyyy').format(date),
            style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
          ),
        ),
      ),
    );
  }

  Widget buildFilterButtons() {
    return Wrap(
      spacing: ScreenUtilHelper.width(8),
      runSpacing: ScreenUtilHelper.height(8),
      children: [
        buildFilterButton('Today', () {
          final now = DateTime.now();
          filterByDateRange(now, now);
        }),
        buildFilterButton('This Week', () {
          final now = DateTime.now();
          final start = now.subtract(Duration(days: now.weekday - 1));
          final end = start.add(Duration(days: 6));
          filterByDateRange(start, end);
        }),
        buildFilterButton('Last Week', () {
          final now = DateTime.now();
          final end = now.subtract(Duration(days: now.weekday));
          final start = end.subtract(Duration(days: 6));
          filterByDateRange(start, end);
        }),
        buildFilterButton('This Month', () {
          final now = DateTime.now();
          final start = DateTime(now.year, now.month);
          final end = DateTime(now.year, now.month + 1).subtract(Duration(days: 1));
          filterByDateRange(start, end);
        }),
        buildFilterButton('Last Month', () {
          final now = DateTime.now();
          final start = DateTime(now.year, now.month - 1);
          final end = DateTime(now.year, now.month).subtract(Duration(days: 1));
          filterByDateRange(start, end);
        }),
        buildFilterButton('This Year', () {
          final now = DateTime.now();
          final start = DateTime(now.year);
          final end = DateTime(now.year + 1).subtract(Duration(days: 1));
          filterByDateRange(start, end);
        }),
        buildFilterButton('Last Year', () {
          final now = DateTime.now();
          final start = DateTime(now.year - 1);
          final end = DateTime(now.year).subtract(Duration(days: 1));
          filterByDateRange(start, end);
        }),
        buildFilterButton('Clear', () {
          setState(() {
            startDate = null;
            endDate = null;
          });
          leadController.fetchLeads();
        }),
      ],
    );
  }

  Widget buildFilterButton(String label, VoidCallback onPressed) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue.shade600,
        padding: EdgeInsets.symmetric(
          horizontal: ScreenUtilHelper.width(16),
          vertical: ScreenUtilHelper.height(10),
        ),
      ),
      onPressed: onPressed,
      child: Text(
        label,
        style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Manage Leads", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(16))),
        actions: [
          TextButton.icon(
            icon: Icon(Icons.add, color: Colors.white, size: ScreenUtilHelper.fontSize(18)),
            label: Text(
              "Add Leads",
              style: TextStyle(color: Colors.white, fontSize: ScreenUtilHelper.fontSize(14)),
            ),
            onPressed: () => Get.to(() => AddLeadView()),
          ),
          IconButton(
            tooltip: "View Rescheduled Leads",
            icon: Icon(Icons.schedule, size: ScreenUtilHelper.fontSize(20)),
            onPressed: () => Get.to(() => RescheduleLeadsView()),
          ),
          SizedBox(width: ScreenUtilHelper.width(10)),
        ],
      ),
      body: Column(
        children: [
          // Top Filters and Date Range
          Padding(
            padding: EdgeInsets.all(ScreenUtilHelper.width(16)),
            child: Column(
              children: [
                Row(
                  children: [
                    buildDatePickerField("Start Date", startDate, true),
                    SizedBox(width: ScreenUtilHelper.width(16)),
                    buildDatePickerField("End Date", endDate, false),
                  ],
                ),
                SizedBox(height: ScreenUtilHelper.height(12)),
                buildFilterButtons(),
              ],
            ),
          ),

          // Search bar
          Padding(
            padding: EdgeInsets.symmetric(horizontal: ScreenUtilHelper.width(16)),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search by Values',
                prefixIcon: Icon(Icons.search, size: ScreenUtilHelper.fontSize(20)),
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: ScreenUtilHelper.width(12),
                  vertical: ScreenUtilHelper.height(10),
                ),
              ),
              onChanged: (val) => leadController.searchLeads(val),
            ),
          ),

          SizedBox(height: ScreenUtilHelper.height(10)),

          // Table
          Expanded(
            child: Obx(() {
              if (leadController.filteredLeads.isEmpty) {
                return Center(
                  child: Text(
                    "No Leads Found",
                    style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14)),
                  ),
                );
              }

              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  headingRowColor: MaterialStateProperty.all(Colors.grey.shade300),
                  dataRowMinHeight: ScreenUtilHelper.height(48),
                  dataRowMaxHeight: ScreenUtilHelper.height(60),
                  columns: [
                    DataColumn(label: Text('#', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                    DataColumn(label: Text('Created', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                    DataColumn(label: Text('Name', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                    DataColumn(label: Text('Qualif', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                    DataColumn(label: Text('YOP', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                    DataColumn(label: Text('Mobile', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                    DataColumn(label: Text('Location', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                    DataColumn(label: Text('Course', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                    DataColumn(label: Text('FolUps', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                    DataColumn(label: Text('Sent', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                    DataColumn(label: Text('Reschedule', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                    DataColumn(label: Text('Assignee', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                    DataColumn(label: Text('Source', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                    DataColumn(label: Text('Actions', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(13)))),
                  ],
                  rows: List.generate(leadController.filteredLeads.length, (index) {
                    final lead = leadController.filteredLeads[index];
                    return DataRow(
                      cells: [
                        DataCell(Text('${index + 1}', style: TextStyle(fontSize: ScreenUtilHelper.fontSize(12)))),
                        DataCell(Text(DateFormat('dd-MM-yyyy').format(lead.createdAt), style: TextStyle(fontSize: ScreenUtilHelper.fontSize(12)))),
                        DataCell(Text(lead.name, style: TextStyle(fontSize: ScreenUtilHelper.fontSize(12)))),
                        DataCell(Text(lead.qualification, style: TextStyle(fontSize: ScreenUtilHelper.fontSize(12)))),
                        DataCell(Text(lead.yearOfPassing, style: TextStyle(fontSize: ScreenUtilHelper.fontSize(12)))),
                        DataCell(Text(lead.phone, style: TextStyle(fontSize: ScreenUtilHelper.fontSize(12)))),
                        DataCell(Text(lead.location, style: TextStyle(fontSize: ScreenUtilHelper.fontSize(12)))),
                        DataCell(Text(lead.course, style: TextStyle(fontSize: ScreenUtilHelper.fontSize(12)))),
                        DataCell(Text(lead.followUp, style: TextStyle(fontSize: ScreenUtilHelper.fontSize(12)))),
                        DataCell(Text(lead.detailsSent, style: TextStyle(fontSize: ScreenUtilHelper.fontSize(12)))),
                        DataCell(
                          SizedBox(
                            width: ScreenUtilHelper.width(120),
                            child: Wrap(
                              direction: Axis.vertical,
                              spacing: ScreenUtilHelper.height(4),
                              children: [
                                Text(
                                  lead.rescheduleDate != null
                                      ? DateFormat('dd-MM-yyyy').format(lead.rescheduleDate!)
                                      : 'No Date',
                                  style: TextStyle(fontSize: ScreenUtilHelper.fontSize(11)),
                                ),
                                TextButton.icon(
                                  onPressed: () => Get.dialog(RescheduleView(lead: lead)),
                                  icon: Icon(Icons.calendar_today, size: ScreenUtilHelper.fontSize(12)),
                                  label: Text(""),
                                  style: TextButton.styleFrom(padding: EdgeInsets.zero),
                                ),
                              ],
                            ),
                          ),
                        ),
                        DataCell(Text(lead.assignedTo, style: TextStyle(fontSize: ScreenUtilHelper.fontSize(12)))),
                        DataCell(Text(lead.source, style: TextStyle(fontSize: ScreenUtilHelper.fontSize(12)))),
                        DataCell(
                          IconButton(
                            icon: Icon(Icons.delete, color: Colors.red, size: ScreenUtilHelper.fontSize(18)),
                            onPressed: () => leadController.deleteLead(lead.id),
                          ),
                        ),
                      ],
                    );
                  }),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
