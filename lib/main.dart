import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app/controllers/auth_controller.dart';
import 'app/views/auth_view/login_screen.dart';
import 'app/views/auth_view/splash_screen_view.dart';
import 'app/views/employee_view/employee_attendance.dart';
import 'app/views/employee_view/employee_list.dart';
import 'app/views/employee_view/employee_register_screen.dart';
import 'app/views/home_view/dashboard_screen.dart';
import 'app/views/student_view/student_list.dart';
import 'app/views/student_view/student_register_screen.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  Get.put(AuthController(), permanent: true);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'KITKAT Admin',
      debugShowCheckedModeBanner: false,
      initialRoute: '/splash',
      getPages: [
        GetPage(name: '/splash', page: () =>  SplashScreen()),
        GetPage(name: '/login', page: () => LoginScreen()),
        GetPage(name: '/dashboard', page: () => KitkatDashboardMobile()),
        GetPage(name: '/student-register', page: () => RegisterStudentScreen()),
        GetPage(name: '/employee-register', page: () => EmployeeRegisterScreen()),
        GetPage(name: '/student-list', page: () => StudentListScreen()),
        GetPage(name: '/employee-list', page: () => EmployeeListScreen()),
        GetPage(name: '/employee-attendance', page: () => AttendanceView()),
      ],
    );
  }
}
