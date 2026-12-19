import 'package:library_web/models/report_model.dart';

class MockReports {
  MockReports._();

  static const ReportsData data = ReportsData(
    borrowedBooks: [
      CategoryReport(category: 'Novel', borrowedBooks: 16),
      CategoryReport(category: 'Thriller', borrowedBooks: 12),
      CategoryReport(category: 'Science', borrowedBooks: 10),
      CategoryReport(category: 'Self-Development', borrowedBooks: 8),
    ],
    orders: [
      OrderStatusReport(status: 'Preparing', count: 6),
      OrderStatusReport(status: 'Sent', count: 11),
      OrderStatusReport(status: 'Received', count: 7),
    ],
  );
}
