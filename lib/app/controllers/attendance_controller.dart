import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/attendance_model.dart';

class AttendanceController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  RxList<AttendanceModel> attendanceList = <AttendanceModel>[].obs;

  // Form fields
  RxString selectedEmployeeId = ''.obs;
  RxString selectedStatus = ''.obs;
  RxBool permission = false.obs;
  RxBool leave = false.obs;
  Rx<DateTime?> inDate = Rx<DateTime?>(null);
  Rx<DateTime?> outDate = Rx<DateTime?>(null);
  RxString inTime = ''.obs;
  RxString outTime = ''.obs;
  RxString comments = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _listenToAttendanceChanges();
  }

  /// Add attendance to Firestore
  Future<void> addAttendance() async {
    final attendance = AttendanceModel(
      id: '',
      employeeId: selectedEmployeeId.value,
      statusWork: selectedStatus.value,
      permission: permission.value,
      leave: leave.value,
      inDate: inDate.value ?? DateTime.now(),
      outDate: outDate.value ?? DateTime.now(),
      inTime: inTime.value,
      outTime: outTime.value,
      comments: comments.value,
    );

    final doc = await _firestore.collection('attendance').add(attendance.toMap());
    attendanceList.add(attendance.copyWith(id: doc.id));
  }

  /// Real-time listener for attendance updates
  void _listenToAttendanceChanges() {
    _firestore.collection('attendance').snapshots().listen((snapshot) {
      attendanceList.value = snapshot.docs.map((doc) {
        return AttendanceModel.fromMap(doc.data(), doc.id);
      }).toList();
    });
  }

  /// Optional: Delete attendance record
  Future<void> deleteAttendance(String id) async {
    await _firestore.collection('attendance').doc(id).delete();
  }
}
