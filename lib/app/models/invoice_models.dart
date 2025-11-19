class InvoiceItem {
  String description;
  int qty;
  double unitPrice;

  InvoiceItem({
    this.description = '',
    this.qty = 0,
    this.unitPrice = 0.0,
  });

  double get price => qty * unitPrice;
}

class Client {
  final String id;
  final String name;
  final String gstin;

  Client({required this.id, required this.name, required this.gstin});
}
