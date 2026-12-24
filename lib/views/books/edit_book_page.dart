import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_web/controllers/books/books_cubit.dart';
import 'package:library_web/core/constants/app_colors.dart';
import 'package:library_web/core/routes/app_routes.dart';
import 'package:library_web/models/book_model.dart';
import 'package:library_web/widgets/admin_app_bar.dart';
import 'package:library_web/widgets/books/book_form_card.dart';
import 'package:material_ui/material_ui.dart';

class EditBookPage extends StatefulWidget {
  final Book book;

  const EditBookPage({super.key, required this.book});

  @override
  State<EditBookPage> createState() => _EditBookPageState();
}

class _EditBookPageState extends State<EditBookPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _authorController;
  late final TextEditingController _quantityController;
  late final TextEditingController _priceController;
  late final TextEditingController _descriptionController;

  static const _categories = [
    'Novel', 'Thriller', 'Self-Development', 'Science', 'History',
    'Fantasy', 'Romance', 'Biography', 'Technology', 'Other',
  ];

  late String _selectedCategory;
  String? _coverImageBase64;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final book = widget.book;
    _nameController = TextEditingController(text: book.name);
    _authorController = TextEditingController(text: book.author);
    _quantityController = TextEditingController(text: book.stock.toString());
    _priceController = TextEditingController(text: book.price.toStringAsFixed(2));
    _descriptionController = TextEditingController(text: book.description);
    _selectedCategory = _categories.contains(book.category) ? book.category : 'Other';
    _coverImageBase64 = book.coverImage;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _authorController.dispose();
    _quantityController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _saveChanges() {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);

    context.read<BooksCubit>().updateBook(
      id: widget.book.id,
      name: _nameController.text.trim(),
      author: _authorController.text.trim(),
      category: _selectedCategory,
      stock: int.parse(_quantityController.text.trim()),
      price: double.parse(_priceController.text.trim()),
      description: _descriptionController.text.trim(),
      coverImage: _coverImageBase64,
    );

    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.books,
      (route) => route.settings.name == AppRoutes.dashboard,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AdminAppBar(activePage: 'Books'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 42),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 626),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back, size: 16),
                  label: const Text('Back to Books'),
                ),
                const SizedBox(height: 12),
                BookFormCard(
                  formKey: _formKey,
                  nameController: _nameController,
                  authorController: _authorController,
                  quantityController: _quantityController,
                  priceController: _priceController,
                  descriptionController: _descriptionController,
                  categories: _categories,
                  selectedCategory: _selectedCategory,
                  onCategoryChanged: (value) {
                    if (value != null) setState(() => _selectedCategory = value);
                  },
                  coverImageBase64: _coverImageBase64,
                  onCoverChanged: (value) => _coverImageBase64 = value,
                  isEditing: true,
                  isSaving: _isSaving,
                  onSave: _saveChanges,
                  onCancel: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
