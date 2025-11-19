class EmployeeModel {
  final String employeeId;
  final String firstName;
  final String lastName;
  final String fatherName;
  final String motherName;
  final String dob;
  final String email;
  final String address;
  final String contactNumber;
  final String alternateNumber;
  final String gender;
  final String maritalStatus;
  final String qualification;
  final String workExperience;
  final String designation;
  final String salary;
  final String joiningDate;
  final String imageUrl;
  final String? remarks;

  EmployeeModel({
    required this.employeeId,
    required this.firstName,
    required this.lastName,
    required this.fatherName,
    required this.motherName,
    required this.dob,
    required this.email,
    required this.address,
    required this.contactNumber,
    required this.alternateNumber,
    required this.gender,
    required this.maritalStatus,
    required this.qualification,
    required this.workExperience,
    required this.designation,
    required this.salary,
    required this.joiningDate,
    required this.imageUrl,
    this.remarks,
  });

  Map<String, dynamic> toMap() {
    return {
      "employeeId": employeeId,
      "firstName": firstName,
      "lastName": lastName,
      "fatherName": fatherName,
      "motherName": motherName,
      "dob": dob,
      "email": email,
      "address": address,
      "contactNumber": contactNumber,
      "alternateNumber": alternateNumber,
      "gender": gender,
      "maritalStatus": maritalStatus,
      "qualification": qualification,
      "workExperience": workExperience,
      "designation": designation,
      "salary": salary,
      "joiningDate": joiningDate,
      "imageUrl": imageUrl,
      "remarks": remarks ?? "",
    };
  }

  factory EmployeeModel.fromMap(Map<String, dynamic> map) {
    return EmployeeModel(
      employeeId: map['employeeId'] ?? '',
      firstName: map['firstName'] ?? '',
      lastName: map['lastName'] ?? '',
      fatherName: map['fatherName'] ?? '',
      motherName: map['motherName'] ?? '',
      dob: map['dob'] ?? '',
      email: map['email'] ?? '',
      address: map['address'] ?? '',
      contactNumber: map['contactNumber'] ?? '',
      alternateNumber: map['alternateNumber'] ?? '',
      gender: map['gender'] ?? '',
      maritalStatus: map['maritalStatus'] ?? '',
      qualification: map['qualification'] ?? '',
      workExperience: map['workExperience'] ?? '',
      designation: map['designation'] ?? '',
      salary: map['salary'] ?? '',
      joiningDate: map['joiningDate'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      remarks: map['remarks'] ?? '',
    );
  }

  /// ✅ Add this copyWith method:
  EmployeeModel copyWith({
    String? firstName,
    String? lastName,
    String? email,
    String? designation,
    String? salary,
    String? gender,
    String? maritalStatus,
    String? imageUrl,
  }) {
    return EmployeeModel(
      employeeId: employeeId,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      fatherName: fatherName,
      motherName: motherName,
      dob: dob,
      email: email ?? this.email,
      address: address,
      contactNumber: contactNumber,
      alternateNumber: alternateNumber,
      gender: gender ?? this.gender,
      maritalStatus: maritalStatus ?? this.maritalStatus,
      qualification: qualification,
      workExperience: workExperience,
      designation: designation ?? this.designation,
      salary: salary ?? this.salary,
      joiningDate: joiningDate,
      imageUrl: imageUrl ?? this.imageUrl,
      remarks: remarks,
    );
  }
}
