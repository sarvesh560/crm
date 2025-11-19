import 'package:crm/app/controllers/attendance_controller.dart';
import 'package:crm/app/controllers/auth_controller.dart';
import 'package:crm/app/views/employee_view/employee_register_screen.dart';
import 'package:crm/app/views/student_view/student_register_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../controllers/dashboard_controller.dart';
import '../customer_view/cash_view.dart';
import '../customer_view/customer_list.dart';
import '../customer_view/customer_register.dart';
import '../customer_view/receipt_view.dart';
import '../employee_view/attendance_table.dart';
import '../employee_view/employee_attendance.dart';
import '../employee_view/employee_list.dart';
import '../interview_schedule/interview_register.dart';
import '../interview_schedule/manage_interview.dart';
import '../lead_view/add_lead_view.dart';
import '../lead_view/manage_lead_view.dart';
import '../lead_view/reshedule_page.dart';
import '../manage_report/GST_view.dart';
import '../manage_report/Non_GST_view.dart';
import '../manage_report/cash_report.dart';
import '../master/admin_list_screen.dart';
import '../master/course_view.dart';
import '../master/create_staff.dart';
import '../master/invoice_no.dart';
import '../master/set_employee_id.dart';
import '../master/set_student_id.dart';
import '../student_view/student_list.dart';
import '../vendor_view/manage_vendor.dart';
import '../vendor_view/register_vendor.dart';

class EmployeeAttendanceTableScreen extends StatelessWidget {
  const EmployeeAttendanceTableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Employee Attendance Table")),
      body: const Center(child: Text("Attendance Table goes here")),
    );
  }
}

class KitkatDashboardMobile extends StatefulWidget {
  const KitkatDashboardMobile({super.key});

  @override
  State<KitkatDashboardMobile> createState() => _KitkatDashboardMobileState();
}

class _KitkatDashboardMobileState extends State<KitkatDashboardMobile> {
  final AttendanceController attendanceController = Get.put(AttendanceController());
  final DashboardController controller = Get.put(DashboardController());
  final ScrollController _scrollController = ScrollController();
  final AuthController _authController = Get.put(AuthController());

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: SafeArea(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: BoxDecoration(color: Colors.blue.shade50),
                child: Row(
                  children: [
                    const CircleAvatar(child: Text('A')),
                    const SizedBox(width: 12),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text("Admin", style: TextStyle(fontWeight: FontWeight.bold)),
                        Text("KITKAT Technologies"),
                      ],
                    ),
                  ],
                ),
              ),
              _buildDrawerItem(Icons.person_add, "Add Employee", () {
                Get.to(() => EmployeeRegisterScreen());
              }),
              _buildDrawerItem(Icons.school, "Add Student", () {
                Get.to(() => RegisterStudentScreen());
              }),
              ExpansionTile(
                leading: const Icon(Icons.people_outline),
                title: const Text("Employee Info"),
                children: [
                  ListTile(
                    leading: const Icon(Icons.list),
                    title: const Text("Employee List"),
                    onTap: () {
                      Get.back();
                      Get.to(() => EmployeeListScreen());
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.add),
                    title: const Text("Add Employee"),
                    onTap: () {
                      Get.back();
                      Get.to(() => EmployeeRegisterScreen());
                    },
                  ),
                ],
              ),
              ExpansionTile(
                leading: const Icon(Icons.person_outline),
                title: const Text("Student Info"),
                children: [
                  ListTile(
                    leading: const Icon(Icons.list),
                    title: const Text("Student List"),
                    onTap: () {
                      Get.back();
                      Get.to(() => StudentListScreen());
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.add),
                    title: const Text("Add Student"),
                    onTap: () {
                      Get.back();
                      Get.to(() => RegisterStudentScreen());
                    },
                  ),
                ],
              ),
              ExpansionTile(
                leading: const Icon(Icons.event),
                title: const Text("Attendance"),
                children: [
                  ListTile(
                    leading: const Icon(Icons.add_box_outlined),
                    title: const Text("Add Attendance"),
                    onTap: () {
                      Get.back();
                      Get.to(() => AttendanceView());
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.list),
                    title: const Text("View Attendance "),
                    onTap: () {
                      Get.back();
                      Get.to(() => EmployeeAttendanceTable());
                    },
                  ),
                ],
              ),
              ExpansionTile(
                leading: const Icon(Icons.person_outline),
                title: const Text("Customer"),
                children: [
                  ListTile(
                    leading: const Icon(Icons.add_box_outlined),
                    title: const Text("Add Customer"),
                    onTap: () {
                      Get.back();
                      Get.to(() => RegisterCustomerView());
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.list),
                    title: const Text("Customer List"),
                    onTap: () {
                      Get.back();
                      Get.to(() => CustomerListView());
                    },
                  ),
                ],
              ),
              ExpansionTile(
                leading: const Icon(Icons.person_outline),
                title: const Text("Vendors"),
                children: [
                  ListTile(
                    leading: const Icon(Icons.add_box_outlined),
                    title: const Text("Add Vendors"),
                    onTap: () {
                      Get.back();
                      Get.to(() => VendorRegisterView());
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.list),
                    title: const Text("Manage Vendors"),
                    onTap: () {
                      Get.back();
                      Get.to(() => VendorListView());
                    },
                  ),
                ],
              ),
              ExpansionTile(
                leading: const Icon(Icons.person_outline),
                title: const Text("Leads"),
                children: [
                  ListTile(
                    leading: const Icon(Icons.add_box_outlined),
                    title: const Text("Add Leads"),
                    onTap: () {
                      Get.back();
                      Get.to(() => AddLeadView());
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.list),
                    title: const Text("Manage Leads"),
                    onTap: () {
                      Get.back();
                      Get.to(() => ManageLeadsView());
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.list),
                    title: const Text("Rescheduled Leads"),
                    onTap: () {
                      Get.back();
                      Get.to(() => RescheduleLeadsView());
                    },
                  ),
                ],
              ),
              ExpansionTile(
                leading: const Icon(Icons.receipt),
                title: const Text("Receipt"),
                children: [
                  ListTile(
                    leading: const Icon(Icons.list),
                    title: const Text("Cash In"),
                    onTap: () {
                      Get.back();
                      Get.to(() => CashInView());
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.list),
                    title: const Text("Cash Out"),
                    onTap: () {
                      Get.back();
                      Get.to(() => ReceiptView());
                    },
                  ),
                ],
              ),
              ExpansionTile(
                leading: const Icon(Icons.calendar_today_sharp),
                title: const Text("Interview"),
                children: [
                  ListTile(
                    leading: const Icon(Icons.add_box_outlined),
                    title: const Text("Schedule"),
                    onTap: () {
                      Get.back();
                      Get.to(() => InterviewRegister());
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.list),
                    title: const Text("Manage Interview"),
                    onTap: () {
                      Get.back();
                      Get.to(() => ManageInterviewScreen());
                    },
                  ),
                ],
              ),
              ExpansionTile(
                leading: const Icon(Icons.bar_chart),
                title: const Text("Reports"),
                children: [
                  ListTile(
                    leading: const Icon(Icons.list),
                    title: const Text("Manage Reports"),
                    onTap: () {
                      Get.back();
                      Get.to(() => DashboardView());
                    },
                  ),
                ],
              ),
              ExpansionTile(
                leading: const Icon(Icons.archive),
                title: const Text("Billing"),
                children: [
                  ListTile(
                    leading: const Icon(Icons.request_quote_outlined),
                    title: const Text("GST"),
                    onTap: () {
                      Get.back();
                      Get.to(() => InvoiceView());
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.request_quote_outlined),
                    title: const Text("Non-GST"),
                    onTap: () {
                      Get.back();
                      Get.to(() => InvoiceScreen());
                    },
                  ),
                ],
              ),
              ExpansionTile(
                leading: const Icon(Icons.shop),
                title: const Text("Master"),
                children: [
                  ListTile(
                    leading: const Icon(Icons.shop_outlined),
                    title: const Text("Invoice No"),
                    onTap: () {
                      Get.back();
                      Get.to(() => SetInvoiceIdScreen());
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.shop_outlined),
                    title: const Text("Student Id"),
                    onTap: () {
                      Get.back();
                      Get.to(() => StudentIdView());
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.shop_outlined),
                    title: const Text("Employee Id"),
                    onTap: () {
                      Get.back();
                      Get.to(() => SetEmployeeIdView());
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.menu_book),
                    title: const Text("Create Staff"),
                    onTap: () {
                      Get.back();
                      Get.to(() => RegisterAdminView());
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.menu_book),
                    title: const Text("Course Fees"),
                    onTap: () {
                      Get.back();
                      Get.to(() => CoursePlanView());
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.menu_book),
                    title: const Text("Admins"),
                    onTap: () {
                      Get.back();
                      Get.to(() => AdminListScreen());
                    },
                  ),
                ],
              ),
              _buildDrawerItem(Icons.logout, "Logout", () {
                _authController.logout();
              }),
            ],
          ),
        ),
      ),
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset('assets/images/logo.jpeg', height: 30),
            const SizedBox(width: 8),
            const Text("KITKAT", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          const SizedBox(width: 8),
          PopupMenuButton<String>(
            icon: const CircleAvatar(child: Text("A")),
            itemBuilder: (context) => [
              const PopupMenuItem(value: "profile", child: Text("Profile")),
              const PopupMenuItem(value: "logout", child: Text("Logout")),
            ],
            onSelected: (value) {
              if (value == "logout") {}
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildCard("Employees", Icons.people_outline),
                _buildCard("Students", Icons.person_outline),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildCard("Clients", Icons.groups_2_outlined),
                _buildCard("Invoices", Icons.bar_chart_outlined),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Number of Students per Course", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Obx(() => DropdownButton<String>(
                  value: controller.selectedYear.value,
                  items: ["2023", "2024", "2025"].map((year) => DropdownMenuItem(value: year, child: Text(year))).toList(),
                  onChanged: (value) => controller.changeYear(value!),
                )),
              ],
            ),
            const SizedBox(height: 8),
            Obx(() {
              if (controller.studentCourseCounts.isEmpty) {
                return Container(
                  height: 50,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade400),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text("No Data Available"),
                );
              }

              return Container(
                height: 50,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade400),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Scrollbar(
                  controller: _scrollController,
                  thumbVisibility: true,
                  child: SingleChildScrollView(
                    controller: _scrollController,
                    child: Column(
                      children: controller.studentCourseCounts.entries.map((entry) {
                        return ListTile(
                          dense: true,
                          title: Text(entry.key),
                          trailing: Text(entry.value.toString()),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: 24),
            Align(
              alignment: Alignment.centerLeft,
              child: Text("Calendar Events", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ),
            const SizedBox(height: 8),
            Obx(() => TableCalendar(
              firstDay: DateTime.utc(2001, 1, 1),
              lastDay: DateTime.utc(2050, 12, 31),
              focusedDay: controller.focusedDay.value,
              selectedDayPredicate: (day) => isSameDay(day, controller.focusedDay.value),
              onDaySelected: (selectedDay, focusedDay) {
                controller.changeFocusedDay(selectedDay);
              },
              calendarFormat: CalendarFormat.month,
              headerStyle: const HeaderStyle(
                titleCentered: true,
                formatButtonVisible: false,
              ),
              calendarStyle: const CalendarStyle(
                todayDecoration: BoxDecoration(color: Colors.grey, shape: BoxShape.circle),
                selectedDecoration: BoxDecoration(color: Colors.blue, shape: BoxShape.circle),
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(String title, IconData icon) {
    return Expanded(
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        elevation: 2,
        child: InkWell(
          onTap: () {
            if (title == "Students") {
              Get.to(() => RegisterStudentScreen());
            } else if (title == "Employees") {
              Get.to(() => EmployeeRegisterScreen());
            }
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              children: [
                Icon(icon, size: 30),
                const SizedBox(height: 8),
                Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {
        Get.back();
        onTap();
      },
    );
  }
}
