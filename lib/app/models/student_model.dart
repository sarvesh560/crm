class StudentModel {
  final String studentId;
  final String firstName;
  final String lastName;
  final String fatherName;
  final String motherName;
  final String dob;
  final String email;
  final String address;
  final String contactNumber;
  final String altNumber;
  final String gender;
  final String maritalStatus;
  final String qualification;
  final String workExperience;
  final String course;
  final String totalAmount;
  final String remainingAmount;
  final String mentor;
  final String dateOfJoining;
  final String status;
  final String imageUrl;
  final String remarks;

  StudentModel({
    required this.studentId,
    required this.firstName,
    required this.lastName,
    required this.fatherName,
    required this.motherName,
    required this.dob,
    required this.email,
    required this.address,
    required this.contactNumber,
    required this.altNumber,
    required this.gender,
    required this.maritalStatus,
    required this.qualification,
    required this.workExperience,
    required this.course,
    required this.totalAmount,
    required this.remainingAmount,
    required this.mentor,
    required this.dateOfJoining,
    required this.status,
    required this.imageUrl,
    required this.remarks,
  });

  Map<String, dynamic> toMap() {
    return {
      "studentId": studentId,
      "firstName": firstName,
      "lastName": lastName,
      "fatherName": fatherName,
      "motherName": motherName,
      "dob": dob,
      "email": email,
      "address": address,
      "contactNumber": contactNumber,
      "altNumber": altNumber,
      "gender": gender,
      "maritalStatus": maritalStatus,
      "qualification": qualification,
      "workExperience": workExperience,
      "course": course,
      "totalAmount": totalAmount,
      "remainingAmount": remainingAmount,
      "mentor": mentor,
      "dateOfJoining": dateOfJoining,
      "status": status,
      "imageUrl": imageUrl,
      "remarks": remarks,
    };
  }

  factory StudentModel.fromMap(Map<String, dynamic> map) {
    return StudentModel(
      studentId: map['studentId'] ?? '',
      firstName: map['firstName'] ?? '',
      lastName: map['lastName'] ?? '',
      fatherName: map['fatherName'] ?? '',
      motherName: map['motherName'] ?? '',
      dob: map['dob'] ?? '',
      email: map['email'] ?? '',
      address: map['address'] ?? '',
      contactNumber: map['contactNumber'] ?? '',
      altNumber: map['altNumber'] ?? '',
      gender: map['gender'] ?? '',
      maritalStatus: map['maritalStatus'] ?? '',
      qualification: map['qualification'] ?? '',
      workExperience: map['workExperience'] ?? '',
      course: map['course'] ?? '',
      totalAmount: map['totalAmount'] ?? '',
      remainingAmount: map['remainingAmount'] ?? '',
      mentor: map['mentor'] ?? '',
      dateOfJoining: map['dateOfJoining'] ?? '',
      status: map['status'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      remarks: map['remarks'] ?? '',
    );
  }
}
