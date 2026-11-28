/// Thrown by the data layer when a database operation fails.
class DatabaseException implements Exception {
  const DatabaseException(this.message);
  final String message;
  @override
  String toString() => 'DatabaseException: $message';
}

/// Thrown when a required file is missing or cannot be read/written.
class FileSystemException implements Exception {
  const FileSystemException(this.message);
  final String message;
  @override
  String toString() => 'FileSystemException: $message';
}

/// Thrown when a .quiz archive cannot be parsed or has an incompatible version.
class ArchiveFormatException implements Exception {
  const ArchiveFormatException(this.message);
  final String message;
  @override
  String toString() => 'ArchiveFormatException: $message';
}

/// Thrown when JSON import validation fails for a specific question.
class JsonImportException implements Exception {
  const JsonImportException(this.message, {this.questionIndex});
  final String message;
  final int? questionIndex;
  @override
  String toString() => 'JsonImportException(q$questionIndex): $message';
}
