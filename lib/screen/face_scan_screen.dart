import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../util/app_colors.dart';
import '../util/face_service.dart';
import '../util/camera_helper.dart';
import '../util/image_storage.dart';
import '../component/custom_button.dart';
import '../component/custom_card.dart';

// Import File - use dart:io on mobile, stub on web
import 'dart:io' if (dart.library.html) '../util/file_stub.dart' show File;

/// Face Scan Screen - For attendance scanning
class FaceScanScreen extends StatefulWidget {
  const FaceScanScreen({super.key});

  @override
  State<FaceScanScreen> createState() => _FaceScanScreenState();
}

class _FaceScanScreenState extends State<FaceScanScreen> {
  FaceService? _faceService;
  final ImagePicker _imagePicker = ImagePicker();
  
  dynamic _selectedImage; // Use dynamic for web compatibility
  bool _isProcessing = false;
  bool _hasCamera = false;
  bool _isCheckingCamera = true;
  Map<String, dynamic>? _scanResult;

  @override
  void initState() {
    super.initState();
    _initializeServices();
    _checkCameraAvailability();
  }

  Future<void> _initializeServices() async {
    try {
      // Delay initialization to prevent blocking the UI
      await Future.delayed(const Duration(milliseconds: 100));
      _faceService = FaceService();
    } catch (e) {
      // Handle initialization error gracefully
      debugPrint('Error initializing FaceService: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Warning: Face service initialization failed: ${e.toString()}'),
            backgroundColor: AppColors.warning,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }

  // Helper to create File from path (only works on mobile)
  // This function is only called when kIsWeb is false
  dynamic _createFileFromPath(String path) {
    // This will only execute on mobile platforms
    // On web, we return early before calling this
    if (kIsWeb) {
      return null;
    }
    // On mobile, File from dart:io is available
    return File(path);
  }

  Future<void> _checkCameraAvailability() async {
    try {
      final hasCamera = await CameraHelper.hasCamera();
      if (mounted) {
        setState(() {
          _hasCamera = hasCamera;
          _isCheckingCamera = false;
        });
      }
    } catch (e) {
      // Handle error gracefully
      if (mounted) {
        setState(() {
          _hasCamera = false;
          _isCheckingCamera = false;
        });
      }
    }
  }

  Future<void> _pickImage() async {
    if (!_hasCamera && !kIsWeb) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Your device has no camera'),
          backgroundColor: AppColors.warning,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
      );
      return;
    }

    try {
      final XFile? image = await _imagePicker.pickImage(
        source: kIsWeb ? ImageSource.gallery : ImageSource.camera,
        imageQuality: 80,
      );

      if (image != null) {
        setState(() {
          if (kIsWeb) {
            _selectedImage = image; // On web, use XFile directly
          } else {
            // Import File from dart:io only on mobile
            _selectedImage = _createFileFromPath(image.path);
          }
          _scanResult = null;
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error picking image: ${e.toString()}'),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  Future<void> _scanFace() async {
    if (_selectedImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select an image first'),
          backgroundColor: AppColors.warning,
        ),
      );
      return;
    }

    if (_faceService == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Face service not initialized. Please try again.'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    setState(() {
      _isProcessing = true;
      _scanResult = null;
    });

    try {
      // Convert to File for face service (web uses XFile, mobile uses File)
      dynamic imageFile = _selectedImage;
      if (kIsWeb) {
        // On web, face scanning is not fully supported
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Face scanning on web is limited. Please use mobile app for full functionality.'),
            backgroundColor: AppColors.warning,
            duration: Duration(seconds: 3),
          ),
        );
        setState(() {
          _isProcessing = false;
        });
        return;
      }
      
      // On mobile, use File from dart:io
      // Cast to File only on non-web platforms
      if (kIsWeb) {
        throw Exception('Face scanning not supported on web');
      }
      // On mobile, we know imageFile is a dart:io File
      // Use dynamic to avoid type conflicts between stub and real File
      final result = await _faceService!.recognizeFace(imageFile as dynamic);
      
      setState(() {
        _scanResult = result;
        _isProcessing = false;
      });

      if (result['success'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.white),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Attendance confirmed: ${result['employee_name']}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            backgroundColor: AppColors.success,
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 4),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result['message'] ?? 'Face recognition failed'),
            backgroundColor: AppColors.error,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      setState(() {
        _isProcessing = false;
      });
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${e.toString()}'),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  @override
  void dispose() {
    _faceService?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('Face Scan'),
        centerTitle: true,
        elevation: 0,
      ),
      body: _isCheckingCamera
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Camera Availability Warning
                  if (!_hasCamera) ...[
                    CustomCard(
                      title: 'No Camera Available',
                      content: 'Your device has no camera. Please use a device with a camera to scan faces.',
                      backgroundColor: AppColors.error,
                    ),
                    const SizedBox(height: 24),
                  ],
                  
                  // Instructions Card
                  CustomCard(
                    title: 'Scan Your Face',
                    content: 'Take a photo of your face to mark attendance. Make sure your face is clearly visible and well-lit.',
                    backgroundColor: AppColors.primaryBlue,
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Image Preview
                  if (_selectedImage != null)
                    Container(
                      height: 300,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.greyLight, width: 2),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: kIsWeb
                            ? FutureBuilder<Uint8List>(
                                future: (_selectedImage as XFile).readAsBytes(),
                                builder: (context, snapshot) {
                                  if (snapshot.hasData) {
                                    return Image.memory(
                                      snapshot.data!,
                                      fit: BoxFit.cover,
                                    );
                                  }
                                  if (snapshot.hasError) {
                                    return const Center(
                                      child: Icon(Icons.error, color: Colors.red),
                                    );
                                  }
                                  return const Center(child: CircularProgressIndicator());
                                },
                              )
                            : kIsWeb
                                ? const SizedBox() // Should not reach here on web
                                : Image.file(
                                    _selectedImage as dynamic, // Cast to avoid type conflict
                                    fit: BoxFit.cover,
                                  ),
                      ),
                    )
                  else
                    Container(
                      height: 300,
                      decoration: BoxDecoration(
                        color: AppColors.greyVeryLight,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.greyLight, width: 2),
                      ),
                      child: const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.camera_alt, size: 64, color: AppColors.grey),
                            SizedBox(height: 16),
                            Text(
                              'No image selected',
                              style: TextStyle(
                                color: AppColors.grey,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  
                  const SizedBox(height: 24),
                  
                  // Pick Image Button
                  CustomButton(
                    key: const ValueKey('pick_image_button'),
                    text: kIsWeb ? 'Pick Image' : 'Take Photo',
                    icon: kIsWeb ? Icons.image : Icons.camera_alt,
                    onPressed: _isProcessing || (!_hasCamera && !kIsWeb) ? null : _pickImage,
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Scan Button
                  CustomButton(
                    key: const ValueKey('scan_face_button'),
                    text: _isProcessing ? 'Processing...' : 'Scan Face',
                    icon: _isProcessing ? Icons.hourglass_empty : Icons.face,
                    onPressed: _isProcessing || _selectedImage == null
                        ? null
                        : _scanFace,
                  ),
                  
                  // Result Display
                  if (_scanResult != null) ...[
                    const SizedBox(height: 24),
                    CustomCard(
                      title: _scanResult!['success'] == true
                          ? 'Attendance Confirmed'
                          : 'Scan Failed',
                      content: _scanResult!['message'] ?? '',
                      backgroundColor: _scanResult!['success'] == true
                          ? AppColors.success
                          : AppColors.error,
                    ),
                    
                    if (_scanResult!['success'] == true) ...[
                      const SizedBox(height: 16),
                      // Show matched employee image if available
                      if (_scanResult!['image_path'] != null && !kIsWeb) ...[
                        Builder(
                          builder: (context) {
                            final imagePath = _scanResult!['image_path'] as String?;
                            final imageFile = imagePath != null 
                                ? ImageStorage.getImageFile(imagePath) 
                                : null;
                            
                            if (imageFile != null && imageFile.existsSync()) {
                              return Container(
                                height: 200,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(color: AppColors.success, width: 3),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.success.withOpacity(0.3),
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(13),
                                  child: Image.file(
                                    imageFile as dynamic,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        color: AppColors.greyVeryLight,
                                        child: const Center(
                                          child: Icon(Icons.image_not_supported, size: 64, color: AppColors.grey),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              );
                            }
                            return const SizedBox.shrink();
                          },
                        ),
                        const SizedBox(height: 16),
                      ],
                      CustomCard(
                        title: 'Employee Details',
                        content: 'Name: ${_scanResult!['employee_name']}\n'
                            'ID: ${_scanResult!['employee_id']}\n'
                            'Similarity: ${((_scanResult!['similarity'] ?? 0) * 100).toStringAsFixed(2)}%',
                        backgroundColor: AppColors.primaryBlue,
                      ),
                    ],
                  ],
                ],
              ),
            ),
    );
  }
}

