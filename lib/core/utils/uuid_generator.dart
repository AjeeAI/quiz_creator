import 'package:uuid/uuid.dart';

/// Centralised UUID v4 generator.
/// All cross-document references use String UUIDs from this generator.
class UuidGenerator {
  UuidGenerator._();

  static const _uuid = Uuid();

  /// Generates a new random UUID v4 string.
  static String generate() => _uuid.v4();
}
