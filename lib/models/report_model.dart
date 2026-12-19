class CategoryReport {
  final String category;
  final int borrowedBooks;

  const CategoryReport({required this.category, required this.borrowedBooks});
}

class OrderStatusReport {
  final String status;
  final int count;

  const OrderStatusReport({required this.status, required this.count});
}

class ReportsData {
  final List<CategoryReport> borrowedBooks;
  final List<OrderStatusReport> orders;

  const ReportsData({required this.borrowedBooks, required this.orders});

  int get totalBorrowedBooks =>
      borrowedBooks.fold(0, (sum, item) => sum + item.borrowedBooks);

  int get totalOrders => orders.fold(0, (sum, item) => sum + item.count);
}
