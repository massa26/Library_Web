import 'package:library_web/models/order_model.dart';

class MockOrders {
  MockOrders._();

  static final List<BorrowingOrder> orders = [
    BorrowingOrder(
      id: 101,
      borrowerName: 'Sara Ahmad',
      phone: '0933123456',
      address: 'Utama Street No.20, Dumbo, New York',
      items: [
        OrderItem(
          bookId: 1,
          bookTitle: 'Carrie Fisher',
          price: 19.99,
          returnDate: DateTime(2026, 12, 15),
        ),
        OrderItem(
          bookId: 2,
          bookTitle: 'The Da Vinci Code',
          price: 39.99,
          returnDate: DateTime(2026, 12, 18),
        ),
      ],
      status: 'Preparing',
      paymentStatus: 'Unpaid',
    ),
    BorrowingOrder(
      id: 102,
      borrowerName: 'Omar Khaled',
      phone: '0998765432',
      address: 'Main Street, Damascus',
      items: [
        OrderItem(
          bookId: 3,
          bookTitle: 'Atomic Habits',
          price: 15.50,
          returnDate: DateTime(2026, 12, 20),
        ),
      ],
      status: 'Sent',
      paymentStatus: 'Paid',
    ),
    BorrowingOrder(
      id: 103,
      borrowerName: 'Lina Mansour',
      phone: '0987654321',
      address: 'Al-Mazzeh, Damascus',
      items: [
        OrderItem(
          bookId: 4,
          bookTitle: 'A Brief History of Time',
          price: 22.00,
          returnDate: DateTime(2026, 12, 22),
        ),
      ],
      status: 'Received',
      paymentStatus: 'Paid',
    ),
  ];
}
