import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../util/app_colors.dart';
import '../util/face_service.dart';
import '../util/camera_helper.dart';
import '../util/image_storage.dart';
import '../component/custom_button.dart';
import '../component/custom_card.dart';

/// Settings Screen - For face enrollment
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final FaceService _faceService = FaceService();
  final ImagePicker _imagePicker = ImagePicker();
  final TextEditingController _employeeIdController = TextEditingController();
  final TextEditingController _employeeNameController = TextEditingController();
  
  File? _selectedImage;
  bool _isProcessing = false;
  bool _hasCamera = false;
  bool _isCheckingCamera = true;
  List<Map<String, dynamic>> _registeredEmployees = [];

  @override
  void initState() {
    super.initState();
    _loadRegisteredEmployees();
    _checkCameraAvailability();
  }

  Future<void> _checkCameraAvailability() async {
    final hasCamera = await CameraHelper.hasCamera();
    setState(() {
      _hasCamera = hasCamera;
      _isCheckingCamera = false;
    });
  }

  Future<void> _loadRegisteredEmployees() async {
    final employees = await _faceService.getRegisteredEmployees();
    setState(() {
      _registeredEmployees = employees;
    });
  }

  Future<void> _pickImage() async {
    if (!_hasCamera) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Your device has no camera'),
          backgroundColor: AppColors.error,
          duration: Duration(seconds: 3),
        ),
      );
      return;
    }

    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
      );

      if (image != null) {
        setState(() {
          _selectedImage = File(image.path);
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

  Future<void> _registerFace() async {
    if (_selectedImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select an image first'),
          backgroundColor: AppColors.warning,
        ),
      );
      return;
    }

    if (_employeeIdController.text.isEmpty ||
        _employeeNameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter employee ID and name'),
          backgroundColor: AppColors.warning,
        ),
      );
      return;
    }

    setState(() {
      _isProcessing = true;
    });

    try {
      final result = await _faceService.registerFace(
        imageFile: _selectedImage!,
        employeeId: _employeeIdController.text.trim(),
        employeeName: _employeeNameController.text.trim(),
      );

      setState(() {
        _isProcessing = false;
      });

      if (result['success'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result['message'] ?? 'Face registered successfully'),
            backgroundColor: AppColors.success,
            behavior: SnackBarBehavior.floating,
          ),
        );
        
        // Clear form
        _employeeIdController.clear();
        _employeeNameController.clear();
        setState(() {
          _selectedImage = null;
        });
        
        // Reload employees
        _loadRegisteredEmployees();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result['message'] ?? 'Face registration failed'),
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

  Future<void> _deleteEmployee(String employeeId) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Employee'),
        content: const Text('Are you sure you want to delete this employee?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      final success = await _faceService.deleteEmployeeFace(employeeId);
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Employee deleted successfully'),
            backgroundColor: AppColors.success,
          ),
        );
        _loadRegisteredEmployees();
      }
    }
  }

  @override
  void dispose() {
    _faceService.dispose();
    _employeeIdController.dispose();
    _employeeNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('Face Enrollment'),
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
                      content: 'Your device has no camera. Please use a device with a camera to register faces.',
                      backgroundColor: AppColors.error,
                    ),
                    const SizedBox(height: 24),
                  ],
                  
                  // Instructions Card
                  CustomCard(
                    title: 'Register Face',
                    content: 'Take a photo of the employee\'s face to register for attendance. Make sure the face is clearly visible and well-lit.',
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Employee ID Input
                  TextField(
                    controller: _employeeIdController,
                    decoration: InputDecoration(
                      labelText: 'Employee ID',
                      hintText: 'Enter employee ID',
                      prefixIcon: const Icon(Icons.badge),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Employee Name Input
                  TextField(
                    controller: _employeeNameController,
                    decoration: InputDecoration(
                      labelText: 'Employee Name',
                      hintText: 'Enter employee name',
                      prefixIcon: const Icon(Icons.person),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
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
                        child: Image.file(
                          _selectedImage!,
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
                    text: 'Take Photo',
                    icon: Icons.camera_alt,
                    onPressed: _isProcessing || !_hasCamera ? null : _pickImage,
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Register Button
                  CustomButton(
                    key: const ValueKey('register_face_button'),
                    text: _isProcessing ? 'Processing...' : 'Register Face',
                    icon: _isProcessing ? Icons.hourglass_empty : Icons.person_add,
                    onPressed: _isProcessing ||
                            _selectedImage == null ||
                            _employeeIdController.text.isEmpty ||
                            _employeeNameController.text.isEmpty
                        ? null
                        : _registerFace,
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // Registered Employees List
                  if (_registeredEmployees.isNotEmpty) ...[
                    Text(
                      'Registered Employees (${_registeredEmployees.length})',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ..._registeredEmployees.map((employee) {
                      final imagePath = employee['image_path'] as String?;
                      final imageFile = imagePath != null 
                          ? ImageStorage.getImageFile(imagePath) 
                          : null;
                      
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          leading: CircleAvatar(
                            radius: 30,
                            backgroundColor: AppColors.primaryBlue.withOpacity(0.1),
                            child: imageFile != null && imageFile.existsSync()
                                ? ClipOval(
                                    child: Image.file(
                                      imageFile,
                                      width: 60,
                                      height: 60,
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) {
                                        return const Icon(Icons.person, color: AppColors.primaryBlue);
                                      },
                                    ),
                                  )
                                : const Icon(Icons.person, color: AppColors.primaryBlue),
                          ),
                          title: Text(
                            employee['employee_name'] ?? 'Unknown',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: Text('ID: ${employee['employee_id']}'),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: AppColors.error),
                            onPressed: () => _deleteEmployee(employee['employee_id']),
                          ),
                        ),
                      );
                    }),
                  ],
                ],
              ),
            ),
    );
  }
}

