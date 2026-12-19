import 'dart:convert';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_web/controllers/books/books_cubit.dart';
import 'package:library_web/core/constants/app_colors.dart';
import 'package:library_web/core/routes/app_routes.dart';
import 'package:library_web/models/book_model.dart';
import 'package:library_web/widgets/admin_app_bar.dart';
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

  late String _selectedCategory;

  Uint8List? _coverBytes;
  String? _coverName;

  bool _isSaving = false;

  final List<String> _categories = [
    'Novel',
    'Thriller',
    'Self-Development',
    'Science',
    'History',
    'Fantasy',
    'Romance',
    'Biography',
    'Technology',
    'Other',
  ];

  @override
  void initState() {
    super.initState();

    final book = widget.book;

    _nameController = TextEditingController(text: book.name);
    _authorController = TextEditingController(text: book.author);
    _quantityController = TextEditingController(text: book.stock.toString());
    _priceController = TextEditingController(text: book.price.toString());
    _descriptionController = TextEditingController(text: book.description);

    _selectedCategory = _categories.contains(book.category)
        ? book.category
        : 'Other';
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

  Future<void> _pickCoverImage() async {
    final files = await FilePicker.pickFiles(type: FileType.image);

    if (files.isEmpty) return;

    final file = files.first;
    final bytes = await file.readAsBytes();

    setState(() {
      _coverBytes = bytes;
      _coverName = file.name;
    });
  }

  void _saveChanges() {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSaving = true;
    });

    final coverImage = _coverBytes != null
        ? base64Encode(_coverBytes!)
        : widget.book.coverImage;

    context.read<BooksCubit>().updateBook(
      id: widget.book.id,
      name: _nameController.text.trim(),
      author: _authorController.text.trim(),
      category: _selectedCategory,
      stock: int.parse(_quantityController.text.trim()),
      price: double.parse(_priceController.text.trim()),
      description: _descriptionController.text.trim(),
      coverImage: coverImage,
    );

    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.books,
      (route) => route.settings.name == AppRoutes.dashboard,
    );
  }

  String? _validateRequired(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }

    return null;
  }

  String? _validateQuantity(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter quantity';
    }

    final quantity = int.tryParse(value);

    if (quantity == null || quantity < 0) {
      return 'Enter a valid quantity';
    }

    return null;
  }

  String? _validatePrice(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter price';
    }

    final price = double.tryParse(value);

    if (price == null || price < 0) {
      return 'Enter a valid price';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          const AdminAppBar(activePage: 'Books'),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(32),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1000),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextButton.icon(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back),
                        label: const Text('Back to Books'),
                      ),

                      const SizedBox(height: 16),

                      Text(
                        'Edit Book',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),

                      const SizedBox(height: 24),

                      _buildFormCard(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLabel('Book Cover Image'),
            const SizedBox(height: 12),
            _buildCoverUpload(),

            const SizedBox(height: 28),

            _buildLabel('Book Name'),
            const SizedBox(height: 8),
            _buildTextField(
              controller: _nameController,
              hint: 'Enter book name',
              validator: _validateRequired,
            ),

            const SizedBox(height: 20),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _buildAuthorField()),
                const SizedBox(width: 20),
                Expanded(child: _buildCategoryField()),
              ],
            ),

            const SizedBox(height: 20),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _buildQuantityField()),
                const SizedBox(width: 20),
                Expanded(child: _buildPriceField()),
              ],
            ),

            const SizedBox(height: 20),

            _buildLabel('Description'),
            const SizedBox(height: 8),
            _buildTextField(
              controller: _descriptionController,
              hint: 'Enter book description',
              maxLines: 5,
              validator: _validateRequired,
            ),

            const SizedBox(height: 32),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 18,
                    ),
                    side: BorderSide(color: AppColors.border),
                  ),
                  child: const Text('Cancel'),
                ),

                const SizedBox(width: 12),

                ElevatedButton(
                  onPressed: _isSaving ? null : _saveChanges,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 18,
                    ),
                  ),
                  child: _isSaving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Save Changes'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAuthorField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Author Name'),
        const SizedBox(height: 8),
        _buildTextField(
          controller: _authorController,
          hint: 'Enter author name',
          validator: _validateRequired,
        ),
      ],
    );
  }

  Widget _buildCategoryField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Category'),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          initialValue: _selectedCategory,
          decoration: _inputDecoration('Select category'),
          items: _categories.map((category) {
            return DropdownMenuItem(value: category, child: Text(category));
          }).toList(),
          onChanged: (value) {
            if (value != null) {
              setState(() {
                _selectedCategory = value;
              });
            }
          },
        ),
      ],
    );
  }

  Widget _buildQuantityField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Available Quantity'),
        const SizedBox(height: 8),
        _buildTextField(
          controller: _quantityController,
          hint: 'Enter quantity',
          keyboardType: TextInputType.number,
          validator: _validateQuantity,
        ),
      ],
    );
  }

  Widget _buildPriceField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Price (\$)'),
        const SizedBox(height: 8),
        _buildTextField(
          controller: _priceController,
          hint: 'Enter price',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          validator: _validatePrice,
        ),
      ],
    );
  }

  Widget _buildLabel(String label) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    String? Function(String?)? validator,
    int maxLines = 1,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      maxLines: maxLines,
      keyboardType: keyboardType,
      decoration: _inputDecoration(hint),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColors.primary),
      ),
    );
  }

  Widget _buildCoverUpload() {
    final existingImage = widget.book.coverImage != null
        ? base64Decode(widget.book.coverImage!)
        : null;

    final imageBytes = _coverBytes ?? existingImage;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          if (imageBytes != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.memory(
                imageBytes,
                height: 150,
                width: 120,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 12),
          ] else ...[
            Icon(
              Icons.cloud_upload_outlined,
              size: 40,
              color: AppColors.textSecondary,
            ),
            const SizedBox(height: 8),
          ],

          Text(
            _coverName ??
                (widget.book.coverImage != null
                    ? 'Current book cover'
                    : 'Upload a book cover image'),
            style: TextStyle(color: AppColors.textSecondary),
          ),

          const SizedBox(height: 12),

          OutlinedButton(
            onPressed: _pickCoverImage,
            child: const Text('Browse'),
          ),
        ],
      ),
    );
  }
}
