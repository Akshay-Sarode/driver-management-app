import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:dio/dio.dart';

import '../services/camera_service.dart';
import '../services/location_service.dart';

// 3rd Party
final firebaseAuthProvider = Provider<FirebaseAuth>((ref) => FirebaseAuth.instance);
final dioProvider = Provider<Dio>((ref) => Dio());
final imagePickerProvider = Provider<ImagePicker>((ref) => ImagePicker());

// Services
final locationServiceProvider = Provider<LocationService>((ref) => LocationServiceImpl());

final cameraServiceProvider = Provider<CameraService>((ref) {
  return CameraServiceImpl(ref.watch(imagePickerProvider));
});
