

import 'package:library_web/models/book_model.dart';

class MockBooks {
  MockBooks._();

  static const List<Book> books = [
    Book(
      id: 1,
      name: 'Carrie Fisher',
      author: 'Carrie Fisher',
      category: 'Novel',
      stock: 5,
      borrowed: 2,
      price: 19.99,
      description: 'A sample novel for the library inventory.',
    ),
    Book(
      id: 2,
      name: 'The Da Vinci Code',
      author: 'Dan Brown',
      category: 'Thriller',
      stock: 3,
      borrowed: 1,
      price: 39.99,
      description:
          'A gripping 2003 thriller by Dan Brown following Harvard symbologist Robert Langdon and cryptologist Sophie Neveu as they unravel clues hidden in art and history after a murder at the Louvre, uncovering a centuries-old secret.',
    ),
    Book(
      id: 3,
      name: 'Atomic Habits',
      author: 'James Clear',
      category: 'Self-Development',
      stock: 7,
      borrowed: 4,
      price: 15.50,
      description:
          'A practical guide to building good habits and breaking bad ones.',
    ),
    Book(
      id: 4,
      name: 'A Brief History of Time',
      author: 'Stephen Hawking',
      category: 'Science',
      stock: 2,
      borrowed: 1,
      price: 22.00,
      description:
          'An introduction to cosmology and the nature of the universe.',
    ),
  ];
}
