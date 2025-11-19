class ReceiptModel {
  final String id;
  final String customerName;
  final String receiptType;
  final String paymentType;
  final double payingAmount;
  final double balanceAmount;
  final DateTime receiptDate;

  ReceiptModel({
    required this.id,
    required this.customerName,
    required this.receiptType,
    required this.paymentType,
    required this.payingAmount,
    required this.balanceAmount,
    required this.receiptDate,
  });
}
