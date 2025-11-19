class VendorModel {
  String id;
  final String name;
  final String type;
  final String mobile;
  final String email;
  final String address;
  final String currentBalance;
  final String paidAmount;
  final String remainingAmount;
  final String comments;

  VendorModel({
    this.id = '',
    required this.name,
    required this.type,
    required this.mobile,
    required this.email,
    required this.address,
    required this.currentBalance,
    required this.paidAmount,
    required this.remainingAmount,
    required this.comments,
  });

  factory VendorModel.fromMap(Map<String, dynamic> map, String docId) {
    return VendorModel(
      id: docId,
      name: map['name'] ?? '',
      type: map['type'] ?? '',
      mobile: map['mobile'] ?? '',
      email: map['email'] ?? '',
      address: map['address'] ?? '',
      currentBalance: map['currentBalance'] ?? '',
      paidAmount: map['paidAmount'] ?? '',
      remainingAmount: map['remainingAmount'] ?? '',
      comments: map['comments'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'type': type,
      'mobile': mobile,
      'email': email,
      'address': address,
      'currentBalance': currentBalance,
      'paidAmount': paidAmount,
      'remainingAmount': remainingAmount,
      'comments': comments,
    };
  }
}
