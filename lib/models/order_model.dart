class OrderItem {
  final int bookId;
  final String bookTitle;
  final double price;
  final DateTime returnDate;
  final int quantity;

  const OrderItem({
    required this.bookId,
    required this.bookTitle,
    required this.price,
    required this.returnDate,
    this.quantity = 1,
  });
}

class BorrowingOrder {
  final int id;
  final String borrowerName;
  final String phone;
  final String address;
  final List<OrderItem> items;
  final String status;
  final String paymentStatus;

  const BorrowingOrder({
    required this.id,
    required this.borrowerName,
    required this.phone,
    required this.address,
    required this.items,
    required this.status,
    required this.paymentStatus,
  });

  int get booksCount => items.fold(0, (sum, item) => sum + item.quantity);

  double get total => items.fold(0, (sum, item) => sum + item.price * item.quantity);

  BorrowingOrder copyWith({String? status, String? paymentStatus}) {
    return BorrowingOrder(
      id: id,
      borrowerName: borrowerName,
      phone: phone,
      address: address,
      items: items,
      status: status ?? this.status,
      paymentStatus: paymentStatus ?? this.paymentStatus,
    );
  }
}
