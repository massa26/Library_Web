import 'dart:convert';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_web/controllers/books/books_cubit.dart';
import 'package:library_web/core/constants/app_colors.dart';
import 'package:library_web/core/routes/app_routes.dart';
import 'package:library_web/widgets/admin_app_bar.dart';
import 'package:material_ui/material_ui.dart';

class AddBookPage extends StatefulWidget {
  const AddBookPage({super.key});

  @override
  State<AddBookPage> createState() => _AddBookPageState();
}

class _AddBookPageState extends State<AddBookPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _authorController = TextEditingController();
  final _quantityController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();

  String? _selectedCategory;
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

  String? _validateRequired(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }

    return null;
  }

  String? _validateQuantity(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Quantity is required';
    }

    final quantity = int.tryParse(value);

    if (quantity == null || quantity < 0) {
      return 'Enter a valid quantity';
    }

    return null;
  }

  String? _validatePrice(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Price is required';
    }

    final price = double.tryParse(value);

    if (price == null || price < 0) {
      return 'Enter a valid price';
    }

    return null;
  }

  void _saveBook() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_selectedCategory == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please select a category')));
      return;
    }

    setState(() {
      _isSaving = true;
    });

    context.read<BooksCubit>().addBook(
      name: _nameController.text.trim(),
      author: _authorController.text.trim(),
      category: _selectedCategory!,
      stock: int.parse(_quantityController.text),
      price: double.parse(_priceController.text),
      description: _descriptionController.text.trim(),
      coverImage: _coverBytes == null ? null : base64Encode(_coverBytes!),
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
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back, size: 16),
                  label: const Text('Back to Books'),
                ),
                const SizedBox(height: 12),
                _buildFormCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFormCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Add New Book',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),

            const SizedBox(height: 22),

            _buildLabel('Book Cover Image'),
            const SizedBox(height: 8),
            _buildCoverUpload(),

            const SizedBox(height: 20),

            _buildLabel('Book Name'),
            const SizedBox(height: 8),
            _buildTextField(
              controller: _nameController,
              hint: 'Enter book title',
              validator: (value) => _validateRequired(value, 'Book name'),
            ),

            const SizedBox(height: 18),

            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth < 340) {
                  return Column(
                    children: [
                      _buildAuthorField(),
                      const SizedBox(height: 18),
                      _buildCategoryField(),
                    ],
                  );
                }

                return Row(
                  children: [
                    Expanded(child: _buildAuthorField()),
                    const SizedBox(width: 12),
                    Expanded(child: _buildCategoryField()),
                  ],
                );
              },
            ),

            const SizedBox(height: 18),

            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth < 340) {
                  return Column(
                    children: [
                      _buildQuantityField(),
                      const SizedBox(height: 18),
                      _buildPriceField(),
                    ],
                  );
                }

                return Row(
                  children: [
                    Expanded(child: _buildQuantityField()),
                    const SizedBox(width: 12),
                    Expanded(child: _buildPriceField()),
                  ],
                );
              },
            ),

            const SizedBox(height: 18),

            _buildLabel('Description'),
            const SizedBox(height: 8),
            _buildTextField(
              controller: _descriptionController,
              hint: 'Write a short description of the book',
              maxLines: 4,
            ),

            const SizedBox(height: 26),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _isSaving ? null : _saveBook,
                  child: _isSaving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Save Book'),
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
          validator: (value) => _validateRequired(value, 'Author name'),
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
          decoration: const InputDecoration(hintText: 'Select category'),
          items: _categories.map((category) {
            return DropdownMenuItem(value: category, child: Text(category));
          }).toList(),
          onChanged: (value) {
            setState(() {
              _selectedCategory = value;
            });
          },
          validator: (value) {
            if (value == null) {
              return 'Required';
            }
            return null;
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
          hint: '0',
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
          hint: '0.00',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          validator: _validatePrice,
        ),
      ],
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: AppColors.textPrimary,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(hintText: hint),
    );
  }

  Widget _buildCoverUpload() {
    return InkWell(
      onTap: _pickCoverImage,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: double.infinity,
        height: 105,
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.border, style: BorderStyle.solid),
        ),
        child: _coverBytes == null
            ? const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.cloud_upload_outlined,
                    color: AppColors.primary,
                    size: 22,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Click to upload book cover image',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Browse',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              )
            : Row(
                children: [
                  const SizedBox(width: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(5),
                    child: Image.memory(
                      _coverBytes!,
                      width: 65,
                      height: 80,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _coverName ?? 'Selected image',
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        _coverBytes = null;
                        _coverName = null;
                      });
                    },
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
      ),
    );
  }
}
