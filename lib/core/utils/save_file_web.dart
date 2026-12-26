import 'dart:js_interop';

import 'package:web/web.dart' as web;

const bool canSaveFiles = true;

/// Puts [text] into the downloads of the browser.
void saveTextFile(String name, String text) {
  final file = web.Blob([text.toJS].toJS, web.BlobPropertyBag(type: 'application/json'));
  final address = web.URL.createObjectURL(file);
  web.HTMLAnchorElement()
    ..href = address
    ..download = name
    ..click();
  web.URL.revokeObjectURL(address);
}
