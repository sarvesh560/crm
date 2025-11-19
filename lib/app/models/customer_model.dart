class CustomerModel {
  final String id;
  final String name;
  final String address;
  final String contactNumber;
  final DateTime date;
  final String state;
  final String invoiceNo;
  final String gstIn;
  final double balance;

  CustomerModel({
    required this.id,
    required this.name,
    required this.address,
    required this.contactNumber,
    required this.date,
    required this.state,
    required this.invoiceNo,
    required this.gstIn,
    required this.balance,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'address': address,
      'contactNumber': contactNumber,
      'date': date.toIso8601String(),
      'state': state,
      'invoiceNo': invoiceNo,
      'gstIn': gstIn,
      'balance': balance,
    };
  }

  factory CustomerModel.fromMap(Map<String, dynamic> map, {required String id}) {
    return CustomerModel(
      id: id,
      name: map['name'] ?? '',
      address: map['address'] ?? '',
      contactNumber: map['contactNumber'] ?? '',
      date: DateTime.parse(map['date']),
      state: map['state'] ?? '',
      invoiceNo: map['invoiceNo'] ?? '',
      gstIn: map['gstIn'] ?? '',
      balance: (map['balance'] ?? 0).toDouble(),
    );
  }

  CustomerModel copyWith({
    String? id,
    String? name,
    String? address,
    String? contactNumber,
    DateTime? date,
    String? state,
    String? invoiceNo,
    String? gstIn,
    double? balance,
  }) {
    return CustomerModel(
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      contactNumber: contactNumber ?? this.contactNumber,
      date: date ?? this.date,
      state: state ?? this.state,
      invoiceNo: invoiceNo ?? this.invoiceNo,
      gstIn: gstIn ?? this.gstIn,
      balance: balance ?? this.balance,
    );
  }
}
