import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  var selectedYear = '2025'.obs;
  var focusedDay = DateTime.now().obs;
  var studentCourseCounts = <String, int>{}.obs;


  @override
  void onInit() {
    super.onInit();
    fetchStudentCountsForYear(selectedYear.value);
  }

  void changeYear(String year) {
    selectedYear.value = year;
    fetchStudentCountsForYear(year);
  }

  void changeFocusedDay(DateTime day) {
    focusedDay.value = day;
  }

  Future<void> fetchStudentCountsForYear(String year) async {
    try {
      final snapshot = await FirebaseFirestore.instance.collection('students').get();

      final Map<String, int> counts = {};

      for (var doc in snapshot.docs) {
        final rawDate = doc['dateOfJoining'];
        DateTime? date;

        if (rawDate is Timestamp) {
          date = rawDate.toDate();
        } else if (rawDate is String) {
          date = DateTime.tryParse(rawDate);
        }

        if (date != null && date.year.toString() == year) {
          final courseField = doc['course'];

          List<String> courseList = [];

          if (courseField is List) {
            courseList = courseField.cast<String>();
          } else if (courseField is String) {
            courseList = courseField.split(',').map((e) => e.trim()).toList();
          }

          for (var course in courseList) {
            if (course.isNotEmpty) {
              counts[course] = (counts[course] ?? 0) + 1;
            }
          }
        }
      }

      studentCourseCounts.assignAll(counts);

    } catch (e) {
      Get.snackbar("Error", "Failed to load student data: $e");
    }
  }


}
