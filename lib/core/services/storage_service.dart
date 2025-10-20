import 'dart:io';
import 'dart:typed_data';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final ImagePicker _picker = ImagePicker();

  // Pick image from gallery or camera
  Future<XFile?> pickImage(ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(
        source: source,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );
      return image;
    } catch (e) {
      debugPrint('Error picking image: $e');
      return null;
    }
  }

  // Upload product image and return the download URL
  Future<String> uploadProductImage({
    required String productId,
    required String imagePath,
    Uint8List? imageBytes, // For web uploads
  }) async {
    try {
      final ref = _storage.ref().child('products').child('$productId.jpg');

      UploadTask uploadTask;

      if (kIsWeb && imageBytes != null) {
        // Web upload using bytes
        uploadTask = ref.putData(
          imageBytes,
          SettableMetadata(contentType: 'image/jpeg'),
        );
      } else {
        // Mobile upload using file
        final file = File(imagePath);
        uploadTask = ref.putFile(
          file,
          SettableMetadata(contentType: 'image/jpeg'),
        );
      }

      final snapshot = await uploadTask;
      final downloadUrl = await snapshot.ref.getDownloadURL();

      debugPrint('Product image uploaded successfully: $downloadUrl');
      return downloadUrl;
    } catch (e) {
      debugPrint('Error uploading product image: $e');
      rethrow;
    }
  }

  // Upload multiple product images
  Future<List<String>> uploadProductImages({
    required String productId,
    required List<String> imagePaths,
    List<Uint8List>? imageBytesList, // For web uploads
  }) async {
    try {
      final List<String> downloadUrls = [];

      for (int i = 0; i < imagePaths.length; i++) {
        final ref = _storage
            .ref()
            .child('products')
            .child('${productId}_$i.jpg');

        UploadTask uploadTask;

        if (kIsWeb && imageBytesList != null && i < imageBytesList.length) {
          // Web upload using bytes
          uploadTask = ref.putData(
            imageBytesList[i],
            SettableMetadata(contentType: 'image/jpeg'),
          );
        } else {
          // Mobile upload using file
          final file = File(imagePaths[i]);
          uploadTask = ref.putFile(
            file,
            SettableMetadata(contentType: 'image/jpeg'),
          );
        }

        final snapshot = await uploadTask;
        final downloadUrl = await snapshot.ref.getDownloadURL();
        downloadUrls.add(downloadUrl);
      }

      debugPrint('${downloadUrls.length} product images uploaded successfully');
      return downloadUrls;
    } catch (e) {
      debugPrint('Error uploading product images: $e');
      rethrow;
    }
  }

  // Delete product image
  Future<void> deleteProductImage(String imageUrl) async {
    try {
      final ref = _storage.refFromURL(imageUrl);
      await ref.delete();
      debugPrint('Product image deleted successfully: $imageUrl');
    } catch (e) {
      debugPrint('Error deleting product image: $e');
      rethrow;
    }
  }

  // Get product image download URL
  Future<String> getProductImageUrl(String productId) async {
    try {
      final ref = _storage.ref().child('products').child('$productId.jpg');
      return await ref.getDownloadURL();
    } catch (e) {
      debugPrint('Error getting product image URL: $e');
      rethrow;
    }
  }

  // Upload user profile picture
  Future<String> uploadUserProfilePicture({
    required String userId,
    required String imagePath,
    Uint8List? imageBytes, // For web uploads
  }) async {
    try {
      final ref = _storage.ref().child('users').child('$userId.jpg');

      UploadTask uploadTask;

      if (kIsWeb && imageBytes != null) {
        uploadTask = ref.putData(
          imageBytes,
          SettableMetadata(contentType: 'image/jpeg'),
        );
      } else {
        final file = File(imagePath);
        uploadTask = ref.putFile(
          file,
          SettableMetadata(contentType: 'image/jpeg'),
        );
      }

      final snapshot = await uploadTask;
      final downloadUrl = await snapshot.ref.getDownloadURL();

      debugPrint('User profile picture uploaded successfully: $downloadUrl');
      return downloadUrl;
    } catch (e) {
      debugPrint('Error uploading user profile picture: $e');
      rethrow;
    }
  }

  // Check if file exists in storage
  Future<bool> fileExists(String path) async {
    try {
      final ref = _storage.ref().child(path);
      await ref.getMetadata();
      return true;
    } catch (e) {
      return false;
    }
  }

  // Get file size
  Future<int> getFileSize(String path) async {
    try {
      final ref = _storage.ref().child(path);
      final metadata = await ref.getMetadata();
      return metadata.size ?? 0;
    } catch (e) {
      debugPrint('Error getting file size: $e');
      return 0;
    }
  }
}
