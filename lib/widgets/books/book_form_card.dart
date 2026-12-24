import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import 'book_cover_picker.dart';
import 'book_form_field.dart';

/// The shared form layout used for creating and editing a book.
class BookFormCard extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController authorController;
  final TextEditingController quantityController;
  final TextEditingController priceController;
  final TextEditingController descriptionController;
  final List<String> categories;
  final String? selectedCategory;
  final ValueChanged<String?> onCategoryChanged;
  final String? coverImageBase64;
  final ValueChanged<String?> onCoverChanged;
  final bool isEditing;
  final bool isSaving;
  final VoidCallback onSave;
  final VoidCallback onCancel;

  const BookFormCard({
    super.key,
    required this.formKey,
    required this.nameController,
    required this.authorController,
    required this.quantityController,
    required this.priceController,
    required this.descriptionController,
    required this.categories,
    required this.selectedCategory,
    required this.onCategoryChanged,
    required this.coverImageBase64,
    required this.onCoverChanged,
    required this.isEditing,
    required this.isSaving,
    required this.onSave,
    required this.onCancel,
  });

  String? _required(String? value) {
    if (value == null || value.trim().isEmpty) return 'This field is required';
    return null;
  }

  String? _quantity(String? value) {
    if (value == null || value.trim().isEmpty) return 'Quantity is required';
    final parsed = int.tryParse(value.trim());
    if (parsed == null || parsed < 0) return 'Enter a valid quantity';
    return null;
  }

  String? _price(String? value) {
    if (value == null || value.trim().isEmpty) return 'Price is required';
    final parsed = double.tryParse(value.trim());
    if (parsed == null || !parsed.isFinite || parsed < 0) return 'Enter a valid price';
    return null;
  }

  InputDecoration _dropdownDecoration() => const InputDecoration(
        hintText: 'Select category',
        contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      );

  Widget _categoryField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Category', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.textPrimary)),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          initialValue: selectedCategory,
          decoration: _dropdownDecoration(),
          items: categories.map((category) => DropdownMenuItem(value: category, child: Text(category))).toList(),
          onChanged: onCategoryChanged,
          validator: (value) => value == null ? 'Please select a category' : null,
        ),
      ],
    );
  }

  Widget _pairedFields({required Widget first, required Widget second}) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 420) {
          return Column(children: [first, const SizedBox(height: 18), second]);
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [Expanded(child: first), const SizedBox(width: 16), Expanded(child: second)],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isEditing ? 'Edit Book' : 'Add New Book',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 22),
            const Text('Book Cover Image', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.textPrimary)),
            const SizedBox(height: 8),
            BookCoverPicker(initialImageBase64: coverImageBase64, onChanged: onCoverChanged),
            const SizedBox(height: 20),
            BookFormField(
              label: 'Book Name',
              hint: 'Enter book title',
              controller: nameController,
              validator: _required,
            ),
            const SizedBox(height: 18),
            _pairedFields(
              first: BookFormField(label: 'Author Name', hint: 'Enter author name', controller: authorController, validator: _required),
              second: _categoryField(),
            ),
            const SizedBox(height: 18),
            _pairedFields(
              first: BookFormField(
                label: 'Available Quantity',
                hint: '0',
                controller: quantityController,
                keyboardType: TextInputType.number,
                validator: _quantity,
              ),
              second: BookFormField(
                label: 'Price (\$)',
                hint: '0.00',
                controller: priceController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: _price,
              ),
            ),
            const SizedBox(height: 18),
            BookFormField(
              label: 'Description',
              hint: 'Write a short description of the book',
              controller: descriptionController,
              maxLines: 4,
            ),
            const SizedBox(height: 26),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: isSaving ? null : onCancel,
                  style: TextButton.styleFrom(
                    backgroundColor: AppColors.background,
                    foregroundColor: AppColors.textPrimary,
                    padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text('Cancel'),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: isSaving ? null : onSave,
                  child: isSaving
                      ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.surface))
                      : Text(isEditing ? 'Save Changes' : 'Save Book'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
