import 'package:get/get.dart';
import '../models/course_model.dart';

class CourseController extends GetxController {
  RxList<CourseModel> courseList = <CourseModel>[].obs;

  void addCourse() {
    courseList.add(CourseModel(courseName: '', price: 0.0));
  }

  void updateCourse(int index, String name, double price) {
    courseList[index] = CourseModel(courseName: name, price: price);
  }

  void removeCourse(int index) {
    courseList.removeAt(index);
  }
}
