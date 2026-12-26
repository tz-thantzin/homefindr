import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// What this device remembers. `main` opens it before the first page, so that reading it never
/// has to wait.
final storageProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('Override this with the opened preferences'),
);
