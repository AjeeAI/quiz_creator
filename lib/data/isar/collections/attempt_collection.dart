import 'package:isar_community/isar.dart';
import 'quiz_collection.dart';

part 'attempt_collection.g.dart';

/// Top-level Isar collection representing one student's attempt at a quiz.
/// Answers are embedded directly — no join needed.
@Collection()
class AttemptCollection {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String uuid;

  /// References QuizCollection.uuid
  @Index()
  late String quizUuid;

  @Index()
  late String studentName;

  /// 'in_progress' | 'submitted'
  @Index()
  late String status;

  late int scorePoints;
  late int maxPoints;
  late int startedAt;
  int? submittedAt;
  int? durationSeconds;

  /// All per-question answers embedded in the attempt document.
  late List<StudentAnswerEmbedded> answers;

  AttemptCollection();

  factory AttemptCollection.start({
    required String uuid,
    required String quizUuid,
    required String studentName,
    required int maxPoints,
  }) {
    return AttemptCollection()
      ..uuid = uuid
      ..quizUuid = quizUuid
      ..studentName = studentName
      ..status = 'in_progress'
      ..scorePoints = 0
      ..maxPoints = maxPoints
      ..startedAt = DateTime.now().millisecondsSinceEpoch
      ..submittedAt = null
      ..durationSeconds = null
      ..answers = [];
  }

  Map<String, dynamic> toJson() => {
        'uuid': uuid,
        'quizUuid': quizUuid,
        'studentName': studentName,
        'status': status,
        'scorePoints': scorePoints,
        'maxPoints': maxPoints,
        'startedAt': startedAt,
        'submittedAt': submittedAt,
        'durationSeconds': durationSeconds,
        'answers': answers.map((a) => a.toJson()).toList(),
      };
}
