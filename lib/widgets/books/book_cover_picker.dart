import 'dart:convert';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';

/// Shared book-cover picker with preview, replace and remove actions.
class BookCoverPicker extends StatefulWidget {
  final String? initialImageBase64;
  final ValueChanged<String?> onChanged;

  const BookCoverPicker({
    super.key,
    required this.initialImageBase64,
    required this.onChanged,
  });

  @override
  State<BookCoverPicker> createState() => _BookCoverPickerState();
}

class _BookCoverPickerState extends State<BookCoverPicker> {
  Uint8List? _imageBytes;
  String? _fileName;
  bool _isPicking = false;

  @override
  void initState() {
    super.initState();
    _decodeInitialImage();
  }

  @override
  void didUpdateWidget(covariant BookCoverPicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialImageBase64 != widget.initialImageBase64) {
      _decodeInitialImage();
    }
  }

  void _decodeInitialImage() {
    final encoded = widget.initialImageBase64;
    if (encoded == null || encoded.isEmpty) {
      _imageBytes = null;
      return;
    }
    try {
      _imageBytes = base64Decode(encoded);
    } catch (_) {
      _imageBytes = null;
    }
  }

  Future<void> _pickImage() async {
    if (_isPicking) return;
    setState(() => _isPicking = true);
    try {
      final file = await FilePicker.pickFile(type: FileType.image);
      if (!mounted || file == null) return;
      final fileLength = file.lengthSync();
      if (fileLength != null && fileLength > 5 * 1024 * 1024) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please choose an image smaller than 5 MB.'),
          ),
        );
        return;
      }

      final bytes = await file.readAsBytes();
      if (!mounted) return;

      setState(() {
        _imageBytes = bytes;
        _fileName = file.name;
      });
      widget.onChanged(base64Encode(bytes));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not read the selected image.')),
      );
    } finally {
      if (mounted) setState(() => _isPicking = false);
    }
  }

  void _removeImage() {
    setState(() {
      _imageBytes = null;
      _fileName = null;
    });
    widget.onChanged(null);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: _isPicking ? null : _pickImage,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(minHeight: 100),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.border),
        ),
        child: _imageBytes == null
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    _isPicking
                        ? Icons.hourglass_top
                        : Icons.cloud_upload_outlined,
                    color: AppColors.primary,
                    size: 22,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Click to upload book cover image',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 5),
                  OutlinedButton(
                    onPressed: _isPicking ? null : _pickImage,
                    style: OutlinedButton.styleFrom(
                      visualDensity: VisualDensity.compact,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      side: const BorderSide(color: AppColors.primary),
                    ),
                    child: Text(_isPicking ? 'Loading...' : 'Browse'),
                  ),
                ],
              )
            : Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(5),
                    child: Image.memory(
                      _imageBytes!,
                      width: 64,
                      height: 78,
                      fit: BoxFit.cover,
                      cacheWidth: 192,
                      errorBuilder: (_, _, _) => const SizedBox(
                        width: 64,
                        height: 78,
                        child: Icon(Icons.broken_image_outlined),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _fileName ?? 'Current book cover',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Remove cover image',
                    onPressed: _removeImage,
                    icon: const Icon(Icons.close),
                  ),
                  IconButton(
                    tooltip: 'Change cover image',
                    onPressed: _isPicking ? null : _pickImage,
                    icon: const Icon(Icons.edit_outlined),
                  ),
                ],
              ),
      ),
    );
  }
}
