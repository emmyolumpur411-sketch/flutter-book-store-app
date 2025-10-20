import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

import '../../../shared/models/product.dart';
import '../../../core/services/storage_service.dart';

class ProductFormDialog extends StatefulWidget {
  final Product? product;
  final Function(Product) onSave;

  const ProductFormDialog({super.key, this.product, required this.onSave});

  @override
  State<ProductFormDialog> createState() => _ProductFormDialogState();
}

class _ProductFormDialogState extends State<ProductFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _coverImageUrlController = TextEditingController();
  final _publisherController = TextEditingController();
  final _stockQuantityController = TextEditingController();
  final _releaseDateController = TextEditingController();
  final _popularityRatingController = TextEditingController();

  final StorageService _storageService = StorageService();
  XFile? _selectedImage;
  bool _isUploadingImage = false;

  String _selectedGenre = 'Fiction';
  bool _inStock = true;

  final List<String> _genres = [
    'Fiction',
    'Non-Fiction',
    'Fantasy',
    'Science Fiction',
    'Mystery',
    'Romance',
    'Memoir',
    'Self-Help',
  ];

  @override
  void initState() {
    super.initState();

    if (widget.product != null) {
      final product = widget.product!;
      _titleController.text = product.title;
      _authorController.text = product.author;
      _descriptionController.text = product.description;
      _priceController.text = product.price.toString();
      _coverImageUrlController.text = product.coverImageUrl;
      _publisherController.text = product.publisher;
      _stockQuantityController.text = product.stockQuantity.toString();
      _releaseDateController.text = product.releaseDate.toString();
      _popularityRatingController.text = product.popularityRating.toString();
      _selectedGenre = product.genre;
      _inStock = product.inStock;
    } else {
      // Default values for new book
      _publisherController.text = 'Book Publisher';
      _stockQuantityController.text = '10';
      _releaseDateController.text = DateTime.now().toString();
      _popularityRatingController.text = '50.0';
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    final image = await _storageService.pickImage(source);
    if (image != null) {
      setState(() {
        _selectedImage = image;
        _coverImageUrlController.text = ''; // Clear URL when image is selected
      });
    }
  }

  Future<void> _uploadImage() async {
    if (_selectedImage == null) return;

    setState(() => _isUploadingImage = true);

    try {
      final productId =
          widget.product?.id ?? 'temp_${DateTime.now().millisecondsSinceEpoch}';
      final imageUrl = await _storageService.uploadProductImage(
        productId: productId,
        imagePath: _selectedImage!.path,
      );

      setState(() {
        _coverImageUrlController.text = imageUrl;
        _selectedImage = null; // Clear selected image after upload
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Image uploaded successfully'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to upload image: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isUploadingImage = false);
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _coverImageUrlController.dispose();
    _publisherController.dispose();
    _stockQuantityController.dispose();
    _releaseDateController.dispose();
    _popularityRatingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        height: MediaQuery.of(context).size.height * 0.8,
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // Header
            Row(
              children: [
                Icon(
                  widget.product == null ? Icons.add : Icons.edit,
                  size: 28,
                  color: Theme.of(context).primaryColor,
                ),
                const SizedBox(width: 12),
                Text(
                  widget.product == null ? 'Add Book' : 'Edit Book',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),

            const Divider(),
            const SizedBox(height: 16),

            // Form
            Expanded(
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Book Title
                      TextFormField(
                        controller: _titleController,
                        decoration: const InputDecoration(
                          labelText: 'Book Title *',
                          hintText: 'Enter book title',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Book title is required';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Author
                      TextFormField(
                        controller: _authorController,
                        decoration: const InputDecoration(
                          labelText: 'Author *',
                          hintText: 'Enter author name',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Author is required';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Description
                      TextFormField(
                        controller: _descriptionController,
                        decoration: const InputDecoration(
                          labelText: 'Description *',
                          hintText: 'Enter product description',
                          border: OutlineInputBorder(),
                        ),
                        maxLines: 3,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Description is required';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Price and Genre Row
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _priceController,
                              decoration: const InputDecoration(
                                labelText: 'Price *',
                                hintText: '0.00',
                                prefixText: 'NGN ',
                                border: OutlineInputBorder(),
                              ),
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                  RegExp(r'^\d*\.?\d{0,2}'),
                                ),
                              ],
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Price is required';
                                }
                                final price = double.tryParse(value);
                                if (price == null || price <= 0) {
                                  return 'Invalid price';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: DropdownButtonFormField<String>(
                              value: _selectedGenre,
                              decoration: const InputDecoration(
                                labelText: 'Genre *',
                                border: OutlineInputBorder(),
                              ),
                              items: _genres.map((genre) {
                                return DropdownMenuItem(
                                  value: genre,
                                  child: Text(genre),
                                );
                              }).toList(),
                              onChanged: (value) {
                                setState(() {
                                  _selectedGenre = value!;
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Image Section
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Book Cover Image *',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),

                          // Current image preview or selected image
                          if (_coverImageUrlController.text.isNotEmpty ||
                              _selectedImage != null)
                            Container(
                              height: 150,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade300),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: _selectedImage != null
                                  ? Image.file(
                                      File(_selectedImage!.path),
                                      fit: BoxFit.cover,
                                    )
                                  : Image.network(
                                      _coverImageUrlController.text,
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                            return const Center(
                                              child: Icon(
                                                Icons.image_not_supported,
                                                size: 48,
                                              ),
                                            );
                                          },
                                      loadingBuilder:
                                          (context, child, loadingProgress) {
                                            if (loadingProgress == null)
                                              return child;
                                            return const Center(
                                              child:
                                                  CircularProgressIndicator(),
                                            );
                                          },
                                    ),
                            ),

                          const SizedBox(height: 12),

                          // Image picker buttons
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: () =>
                                      _pickImage(ImageSource.gallery),
                                  icon: const Icon(Icons.photo_library),
                                  label: const Text('Gallery'),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: () =>
                                      _pickImage(ImageSource.camera),
                                  icon: const Icon(Icons.camera_alt),
                                  label: const Text('Camera'),
                                ),
                              ),
                            ],
                          ),

                          if (_selectedImage != null) ...[
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: _isUploadingImage
                                        ? null
                                        : _uploadImage,
                                    child: _isUploadingImage
                                        ? const SizedBox(
                                            height: 20,
                                            width: 20,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                            ),
                                          )
                                        : const Text('Upload Image'),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                IconButton(
                                  onPressed: () => setState(() {
                                    _selectedImage = null;
                                  }),
                                  icon: const Icon(Icons.cancel),
                                  tooltip: 'Cancel',
                                ),
                              ],
                            ),
                          ],

                          // Image URL fallback
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _coverImageUrlController,
                            decoration: const InputDecoration(
                              labelText: 'Or enter Image URL',
                              hintText: 'https://example.com/image.jpg',
                              border: OutlineInputBorder(),
                            ),
                            validator: (value) {
                              if (_selectedImage == null &&
                                  (value == null || value.trim().isEmpty)) {
                                return 'Please select an image or enter a URL';
                              }
                              if (value != null && value.trim().isNotEmpty) {
                                final uri = Uri.tryParse(value);
                                if (uri == null || !uri.hasAbsolutePath) {
                                  return 'Invalid URL';
                                }
                              }
                              return null;
                            },
                          ),

                          const SizedBox(height: 8),
                          const Text(
                            '💡 Tip: You can pick from gallery/camera and upload to Firebase Storage, or paste an existing image URL.',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Publisher
                      TextFormField(
                        controller: _publisherController,
                        decoration: const InputDecoration(
                          labelText: 'Publisher *',
                          hintText: 'Enter publisher name',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Publisher is required';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Stock and Popularity Rating Row
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _stockQuantityController,
                              decoration: const InputDecoration(
                                labelText: 'Stock Quantity *',
                                hintText: '0',
                                border: OutlineInputBorder(),
                              ),
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Stock quantity is required';
                                }
                                final quantity = int.tryParse(value);
                                if (quantity == null || quantity < 0) {
                                  return 'Invalid quantity';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextFormField(
                              controller: _popularityRatingController,
                              decoration: const InputDecoration(
                                labelText: 'Popularity Rating *',
                                hintText: '50.0',
                                border: OutlineInputBorder(),
                              ),
                              keyboardType: TextInputType.numberWithOptions(
                                decimal: true,
                              ),
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                  RegExp(r'^\d*\.?\d{0,2}'),
                                ),
                              ],
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Popularity rating is required';
                                }
                                final rating = double.tryParse(value);
                                if (rating == null ||
                                    rating < 0 ||
                                    rating > 100) {
                                  return 'Rating must be between 0 and 100';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Release Date
                      TextFormField(
                        controller: _releaseDateController,
                        decoration: const InputDecoration(
                          labelText: 'Release Date *',
                          hintText: 'YYYY-MM-DD',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Release date is required';
                          }
                          try {
                            DateTime.parse(value);
                            return null;
                          } catch (e) {
                            return 'Invalid date format (use YYYY-MM-DD)';
                          }
                        },
                      ),
                      const SizedBox(height: 16),

                      // In Stock Toggle
                      SwitchListTile(
                        title: const Text('In Stock'),
                        subtitle: Text(
                          _inStock
                              ? 'Product is available'
                              : 'Product is out of stock',
                        ),
                        value: _inStock,
                        onChanged: (value) {
                          setState(() {
                            _inStock = value;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _saveProduct,
                    child: Text(
                      widget.product == null ? 'Add Book' : 'Update Book',
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _saveProduct() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final now = DateTime.now();
    final product = Product(
      id: widget.product?.id ?? 'book_${now.millisecondsSinceEpoch}',
      title: _titleController.text.trim(),
      author: _authorController.text.trim(),
      description: _descriptionController.text.trim(),
      price: double.parse(_priceController.text),
      rating: widget.product?.rating ?? 0.0,
      ratingCount: widget.product?.ratingCount ?? 0,
      coverImageUrl: _coverImageUrlController.text.trim(),
      imageUrls: widget.product?.imageUrls ?? [],
      genre: _selectedGenre,
      publisher: _publisherController.text.trim(),
      releaseDate: DateTime.parse(_releaseDateController.text),
      popularityRating: double.parse(_popularityRatingController.text),
      inStock: _inStock,
      stockQuantity: int.parse(_stockQuantityController.text),
      createdAt: widget.product?.createdAt ?? now,
      updatedAt: now,
    );

    widget.onSave(product);
    Navigator.of(context).pop();
  }
}
