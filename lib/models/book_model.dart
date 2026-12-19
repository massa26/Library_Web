class Book {
  final int id;
  final String name;
  final String author;
  final String category;
  final int stock;
  final int borrowed;
  final double price;
  final String description;
  final String? coverImage;

  const Book({
    required this.id,
    required this.name,
    required this.author,
    required this.category,
    required this.stock,
    required this.borrowed,
    required this.price,
    required this.description,
    this.coverImage,
  });
  int get availableStock => stock;
}
