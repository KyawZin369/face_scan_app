# Face Scanning System Setup

## Overview
This project implements a face recognition-based attendance system using:
- **Google ML Kit Face Detection** - For detecting and cropping faces
- **TensorFlow Lite (TFLite)** - For running FaceNet/MobileFaceNet model to extract embeddings
- **SQLite** - For storing face embeddings locally
- **Cosine Similarity** - For matching faces

## Flow

### 1. Face Enrollment (Settings Screen)
- User navigates to Settings screen
- Enters Employee ID and Name
- Takes a photo of the employee's face
- System detects face, crops it, extracts embedding
- Stores embedding in SQLite database

### 2. Face Scanning (Face Scan Screen)
- User navigates to Face Scan screen
- Takes a photo
- System detects face, crops it, extracts embedding
- Compares with stored embeddings using cosine similarity
- If match found (similarity > threshold), shows attendance confirmation

## Setup Instructions

### 1. Add TFLite Model
You need to add a FaceNet or MobileFaceNet model file:

1. Download a pre-trained FaceNet/MobileFaceNet model (`.tflite` file)
2. Create `assets/models/` directory in the project root
3. Place the model file as `assets/models/facenet.tflite`
4. Update `pubspec.yaml` to include the asset:

```yaml
flutter:
  assets:
    - assets/models/facenet.tflite
```

5. Update `lib/util/face_embedding.dart` to load the actual model:
   - Uncomment the model loading code
   - Replace the mock embedding with actual model inference

### 2. Android Permissions
Add to `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
```

### 3. iOS Permissions
Add to `ios/Runner/Info.plist`:

```xml
<key>NSCameraUsageDescription</key>
<string>We need camera access to scan faces for attendance</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>We need photo library access to select face images</string>
```

## Project Structure

```
lib/
├── util/
│   ├── database_helper.dart      # SQLite database for embeddings
│   ├── face_detector.dart         # Google ML Kit face detection
│   ├── face_embedding.dart        # TFLite model for embeddings
│   ├── face_matcher.dart          # Cosine similarity matching
│   └── face_service.dart          # Main service combining all utilities
├── screen/
│   ├── face_scan_screen.dart     # Attendance scanning screen
│   └── settings_screen.dart      # Face enrollment screen
└── route/
    └── app_router.dart            # Updated with new routes
```

## Usage

### Enroll Face (Settings)
1. Go to Settings screen
2. Enter Employee ID and Name
3. Click "Take Photo"
4. Take a clear photo of the face
5. Click "Register Face"
6. Face embedding is stored in database

### Scan Face (Attendance)
1. Go to Face Scan screen
2. Click "Take Photo"
3. Take a photo of the face
4. Click "Scan Face"
5. System matches with stored faces
6. If match found, attendance is confirmed

## Configuration

### Similarity Threshold
Default threshold is 0.6 (60% similarity). Adjust in `lib/util/face_matcher.dart`:

```dart
static Map<String, dynamic>? findBestMatch(
  List<double> queryEmbedding,
  List<Map<String, dynamic>> storedFaces, {
  double threshold = 0.6, // Adjust this value
})
```

### Model Configuration
The embedding extraction uses a placeholder implementation. To use a real model:
1. Add your `.tflite` model file
2. Update `lib/util/face_embedding.dart` to load and run the model
3. Replace the mock embedding generation with actual inference

## Notes

- The current implementation uses mock embeddings for demonstration
- Replace with actual TFLite model inference for production use
- Face detection uses Google ML Kit (works offline)
- All embeddings are stored locally in SQLite
- Cosine similarity is used for matching (values range from -1 to 1)

