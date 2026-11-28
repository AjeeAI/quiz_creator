/// Typed failure classes. Use cases return Either<Failure, T>.
/// Never throw exceptions across layer boundaries.
sealed class Failure {
  const Failure(this.message);
  final String message;
}

class DatabaseFailure extends Failure {
  const DatabaseFailure(super.message);
}

class FileSystemFailure extends Failure {
  const FileSystemFailure(super.message);
}

class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure(super.message);
}

class ArchiveFormatFailure extends Failure {
  const ArchiveFormatFailure(super.message);
}

class JsonImportFailure extends Failure {
  const JsonImportFailure(super.message, {this.questionIndex});
  final int? questionIndex;
}

class PermissionFailure extends Failure {
  const PermissionFailure(super.message);
}

class UnknownFailure extends Failure {
  const UnknownFailure(super.message);
}
