import 'package:get/get.dart';
import '../models/receipt_model.dart';

class ReceiptController extends GetxController {
  var receipts = <ReceiptModel>[].obs;
  var filteredReceipts = <ReceiptModel>[].obs;

  var selectedUserType = 'Customer'.obs;
  var searchQuery = ''.obs;

  int currentPage = 0;
  final int pageSize = 5;

  @override
  void onInit() {
    super.onInit();
    fetchReceipts();
    everAll([selectedUserType, searchQuery], (_) => filterReceipts());
  }

  void fetchReceipts() {
    // Dummy data for example
    receipts.value = [
      ReceiptModel(
        id: '1',
        customerName: 'John Doe',
        receiptType: 'Invoice',
        paymentType: 'Cash',
        payingAmount: 100.0,
        balanceAmount: 400.0,
        receiptDate: DateTime.now().subtract(Duration(days: 3)),
      ),
      ReceiptModel(
        id: '2',
        customerName: 'Jane Smith',
        receiptType: 'Receipt',
        paymentType: 'Online Pay',
        payingAmount: 200.0,
        balanceAmount: 800.0,
        receiptDate: DateTime.now().subtract(Duration(days: 1)),
      ),
      // Add more dummy data here
    ];

    filterReceipts();
  }

  void filterReceipts() {
    List<ReceiptModel> filtered = receipts.where((receipt) {
      final matchesUserType = (selectedUserType.value == 'Customer')
          ? receipt.customerName.isNotEmpty // In real case check userType
          : receipt.customerName.isNotEmpty; // Here just dummy logic

      final matchesSearch = receipt.customerName
          .toLowerCase()
          .contains(searchQuery.value.toLowerCase());

      return matchesUserType && matchesSearch;
    }).toList();

    filteredReceipts.value = filtered;
    currentPage = 0; // Reset to first page when filtering
  }

  List<ReceiptModel> get paginatedReceipts {
    int start = currentPage * pageSize;
    int end = start + pageSize;
    if (start > filteredReceipts.length) return [];
    if (end > filteredReceipts.length) end = filteredReceipts.length;
    return filteredReceipts.sublist(start, end);
  }

  void nextPage() {
    if ((currentPage + 1) * pageSize < filteredReceipts.length) {
      currentPage++;
      update();
    }
  }

  void prevPage() {
    if (currentPage > 0) {
      currentPage--;
      update();
    }
  }

  void createReceipt() {
    // Implement your create receipt logic here
  }
}
