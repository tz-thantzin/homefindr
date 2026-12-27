/// Downloads are only supported on the web.
const bool canSaveFiles = false;

void saveTextFile(String name, String text) => throw UnsupportedError('Needs a browser');
