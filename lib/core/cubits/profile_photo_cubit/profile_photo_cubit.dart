import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

import '../../services/shared_prefs_services.dart';

/// The user's profile photo, stored on this device.
/// State = absolute path of the saved image, or null for the default avatar.
///
/// The picked image is resized, copied into the app's documents folder and
/// its path is saved in Prefs per user, so it survives restarts and each
/// account on the device keeps its own photo.
class ProfilePhotoCubit extends Cubit<String?> {
  ProfilePhotoCubit() : super(null) {
    reload();
  }

  final _picker = ImagePicker();

  String get _key =>
      'profile_photo_${FirebaseAuth.instance.currentUser?.uid ?? 'guest'}';

  /// Re-reads the saved photo (call after login / account switch).
  void reload() {
    final path = Prefs.getString(_key);
    emit(path != null && path.isNotEmpty && File(path).existsSync()
        ? path
        : null);
  }

  /// Opens the gallery or camera. Returns true when a new photo was saved,
  /// false when the user cancelled.
  Future<bool> pick(ImageSource source) async {
    final picked = await _picker.pickImage(
      source: source,
      maxWidth: 600,
      maxHeight: 600,
      imageQuality: 85,
    );
    if (picked == null) return false;

    final dir = await getApplicationDocumentsDirectory();
    // New file name each time so Flutter's image cache shows the new photo.
    final target = File(
        '${dir.path}/profile_${DateTime.now().millisecondsSinceEpoch}.jpg');
    await File(picked.path).copy(target.path);

    _deleteCurrent();
    await Prefs.setString(_key, target.path);
    emit(target.path);
    return true;
  }

  Future<void> remove() async {
    _deleteCurrent();
    await Prefs.setString(_key, '');
    emit(null);
  }

  void _deleteCurrent() {
    final current = state;
    if (current == null) return;
    try {
      File(current).deleteSync();
    } catch (e) {
      debugPrint('ProfilePhotoCubit: could not delete old photo: $e');
    }
  }
}
