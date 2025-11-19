import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../models/invoice_models.dart';

class InvoiceController extends GetxController {
  // Clients list
  var clients = <Client>[
    Client(id: '1', name: 'Client A', gstin: '1234567890'),
    Client(id: '2', name: 'Client B', gstin: '0987654321'),
  ].obs;

  var selectedClient = Rxn<Client>();

  // Invoice Items
  var invoiceItems = <InvoiceItem>[InvoiceItem()].obs;

  // Invoice ID
  var invoiceId = ''.obs;

  // Invoice counter (resets daily or can be stored in DB)
  static int _invoiceCounter = 0;

  // =========================
  //      CALCULATIONS
  // =========================
  double get subTotal =>
      invoiceItems.fold(0, (sum, item) => sum + item.price);

  double get igst => subTotal * 0.18; // 18% IGST

  double get total => subTotal + igst;

  @override
  void onInit() {
    super.onInit();
    if (invoiceId.value.isEmpty) {
      generateInvoiceId();
    }
  }

  // =========================
  //      ID METHODS
  // =========================

  /// Auto-generate invoice ID
  void generateInvoiceId() {
    _invoiceCounter++;
    String datePart = DateFormat('yyyyMMdd').format(DateTime.now());
    String counterPart = _invoiceCounter.toString().padLeft(4, '0');
    invoiceId.value = "INV-$datePart-$counterPart";
  }

  /// Manually set invoice ID
  void setInvoiceId(String id) {
    invoiceId.value = id;
    Get.snackbar('Success', 'Invoice ID set to $id');
  }

  // =========================
  //      ITEM METHODS
  // =========================
  void addItem() {
    invoiceItems.add(InvoiceItem());
  }

  void removeItem(int index) {
    if (invoiceItems.length > 1) {
      invoiceItems.removeAt(index);
    }
  }

  void updateItemDescription(int index, String value) {
    invoiceItems[index].description = value;
    invoiceItems.refresh();
  }

  void updateItemQty(int index, String value) {
    int qty = int.tryParse(value) ?? 0;
    invoiceItems[index].qty = qty;
    invoiceItems.refresh();
  }

  void updateItemUnitPrice(int index, String value) {
    double price = double.tryParse(value) ?? 0.0;
    invoiceItems[index].unitPrice = price;
    invoiceItems.refresh();
  }

  // =========================
  //      SAVE & PRINT
  // =========================
  void saveInvoice() {
    if (invoiceId.isEmpty) {
      Get.snackbar('Error', 'Please set an Invoice ID');
      return;
    }
    // Save invoice logic here
    Get.snackbar('Success', 'Invoice saved successfully');
  }

  void printInvoice() {
    // Printing logic here
  }
}
