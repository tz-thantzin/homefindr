/// Only a browser can hand somebody a file without asking where to put it.
const bool canSaveFiles = false;

void saveTextFile(String name, String text) => throw UnsupportedError('Needs a browser');
