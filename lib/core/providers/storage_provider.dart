import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Local key-value storage. Opened in `main` before the first frame, so reads are synchronous.
final storageProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('Override this with the opened preferences'),
);
