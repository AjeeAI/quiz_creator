import 'package:isar_community/isar.dart';

part 'quiz_collection.g.dart';

// Embedded classes are imported after their files are created.
// This file defines the top-level @Collection for quizzes.

/// One answer option for an MCQ question.
@Embedded()
class McqOptionEmbedded {
  late String uuid;
  late int orderIndex;
  late String text;

  /// null if no media attached.
  String? mediaUuid;
  late bool isCorrect;

  McqOptionEmbedded();

  factory McqOptionEmbedded.create({
    required String uuid,
    required int orderIndex,
    required String text,
    String? mediaUuid,
    required bool isCorrect,
  }) {
    return McqOptionEmbedded()
      ..uuid = uuid
      ..orderIndex = orderIndex
      ..text = text
      ..mediaUuid = mediaUuid
      ..isCorrect = isCorrect;
  }

  Map<String, dynamic> toJson() => {
        'uuid': uuid,
        'orderIndex': orderIndex,
        'text': text,
        'mediaUuid': mediaUuid,
        'isCorrect': isCorrect,
      };

  factory McqOptionEmbedded.fromJson(Map<String, dynamic> json) {
    return McqOptionEmbedded()
      ..uuid = json['uuid'] as String? ?? ''
      ..orderIndex = json['orderIndex'] as int? ?? 0
      ..text = json['text'] as String? ?? ''
      ..mediaUuid = json['mediaUuid'] as String?
      ..isCorrect = json['isCorrect'] as bool? ?? false;
  }
}

/// One prompt-response pair in a matching question.
@Embedded()
class MatchingPairEmbedded {
  late String uuid;
  late int orderIndex;
  late String promptText;
  String? promptMediaUuid;
  late String responseText;
  String? responseMediaUuid;

  MatchingPairEmbedded();

  factory MatchingPairEmbedded.create({
    required String uuid,
    required int orderIndex,
    required String promptText,
    String? promptMediaUuid,
    required String responseText,
    String? responseMediaUuid,
  }) {
    return MatchingPairEmbedded()
      ..uuid = uuid
      ..orderIndex = orderIndex
      ..promptText = promptText
      ..promptMediaUuid = promptMediaUuid
      ..responseText = responseText
      ..responseMediaUuid = responseMediaUuid;
  }

  Map<String, dynamic> toJson() => {
        'uuid': uuid,
        'orderIndex': orderIndex,
        'promptText': promptText,
        'promptMediaUuid': promptMediaUuid,
        'responseText': responseText,
        'responseMediaUuid': responseMediaUuid,
      };

  factory MatchingPairEmbedded.fromJson(Map<String, dynamic> json) {
    return MatchingPairEmbedded()
      ..uuid = json['uuid'] as String? ?? ''
      ..orderIndex = json['orderIndex'] as int? ?? 0
      ..promptText = json['promptText'] as String? ?? ''
      ..promptMediaUuid = json['promptMediaUuid'] as String?
      ..responseText = json['responseText'] as String? ?? ''
      ..responseMediaUuid = json['responseMediaUuid'] as String?;
  }
}

/// An extra response with no matching prompt (distractor) in a matching question.
@Embedded()
class MatchingDistractorEmbedded {
  late String uuid;
  late String text;
  String? mediaUuid;

  MatchingDistractorEmbedded();

  factory MatchingDistractorEmbedded.create({
    required String uuid,
    required String text,
    String? mediaUuid,
  }) {
    return MatchingDistractorEmbedded()
      ..uuid = uuid
      ..text = text
      ..mediaUuid = mediaUuid;
  }

  Map<String, dynamic> toJson() => {
        'uuid': uuid,
        'text': text,
        'mediaUuid': mediaUuid,
      };

  factory MatchingDistractorEmbedded.fromJson(Map<String, dynamic> json) {
    return MatchingDistractorEmbedded()
      ..uuid = json['uuid'] as String? ?? ''
      ..text = json['text'] as String? ?? ''
      ..mediaUuid = json['mediaUuid'] as String?;
  }
}

/// One item in a sequencing question. Stored in correct order.
@Embedded()
class SequenceItemEmbedded {
  late String uuid;

  /// 0-based position in the correct order.
  late int correctOrderIndex;
  late String text;
  String? mediaUuid;

  SequenceItemEmbedded();

  factory SequenceItemEmbedded.create({
    required String uuid,
    required int correctOrderIndex,
    required String text,
    String? mediaUuid,
  }) {
    return SequenceItemEmbedded()
      ..uuid = uuid
      ..correctOrderIndex = correctOrderIndex
      ..text = text
      ..mediaUuid = mediaUuid;
  }

  Map<String, dynamic> toJson() => {
        'uuid': uuid,
        'correctOrderIndex': correctOrderIndex,
        'text': text,
        'mediaUuid': mediaUuid,
      };

  factory SequenceItemEmbedded.fromJson(Map<String, dynamic> json) {
    return SequenceItemEmbedded()
      ..uuid = json['uuid'] as String? ?? ''
      ..correctOrderIndex = json['correctOrderIndex'] as int? ?? 0
      ..text = json['text'] as String? ?? ''
      ..mediaUuid = json['mediaUuid'] as String?;
  }
}

/// A rectangular clickable zone on a hotspot image.
/// All coordinates are percentage-based (0.0–1.0) for display-resolution independence.
@Embedded()
class HotspotZoneEmbedded {
  late String uuid;
  late String label;

  /// Left edge as fraction of image width (0.0–1.0).
  late double xPercent;

  /// Top edge as fraction of image height (0.0–1.0).
  late double yPercent;

  /// Zone width as fraction of image width.
  late double widthPercent;

  /// Zone height as fraction of image height.
  late double heightPercent;

  late bool isCorrect;

  HotspotZoneEmbedded();

  factory HotspotZoneEmbedded.create({
    required String uuid,
    required String label,
    required double xPercent,
    required double yPercent,
    required double widthPercent,
    required double heightPercent,
    required bool isCorrect,
  }) {
    return HotspotZoneEmbedded()
      ..uuid = uuid
      ..label = label
      ..xPercent = xPercent
      ..yPercent = yPercent
      ..widthPercent = widthPercent
      ..heightPercent = heightPercent
      ..isCorrect = isCorrect;
  }

  /// Returns true if the tap point (percentage coordinates) is inside this zone.
  bool containsPoint(double tapX, double tapY) {
    return tapX >= xPercent &&
        tapX <= xPercent + widthPercent &&
        tapY >= yPercent &&
        tapY <= yPercent + heightPercent;
  }

  Map<String, dynamic> toJson() => {
        'uuid': uuid,
        'label': label,
        'xPercent': xPercent,
        'yPercent': yPercent,
        'widthPercent': widthPercent,
        'heightPercent': heightPercent,
        'isCorrect': isCorrect,
      };

  factory HotspotZoneEmbedded.fromJson(Map<String, dynamic> json) {
    return HotspotZoneEmbedded()
      ..uuid = json['uuid'] as String? ?? ''
      ..label = json['label'] as String? ?? ''
      ..xPercent = (json['xPercent'] as num?)?.toDouble() ?? 0.0
      ..yPercent = (json['yPercent'] as num?)?.toDouble() ?? 0.0
      ..widthPercent = (json['widthPercent'] as num?)?.toDouble() ?? 0.1
      ..heightPercent = (json['heightPercent'] as num?)?.toDouble() ?? 0.1
      ..isCorrect = json['isCorrect'] as bool? ?? false;
  }
}

/// One student answer for a single question, embedded inside AttemptCollection.
/// Only fields relevant to the question type are populated; others are null/empty.
@Embedded()
class StudentAnswerEmbedded {
  late String questionUuid;
  late bool isCorrect;
  late int pointsAwarded;
  late int answeredAt;

  // ── MCQ ─────────────────────────────────────────────────────────────────
  late List<String> selectedOptionUuids;

  // ── Matching ─────────────────────────────────────────────────────────────
  /// Each entry is encoded as 'promptUuid:responseUuid'.
  late List<String> matchedPairJson;

  // ── Hotspot ──────────────────────────────────────────────────────────────
  double? tapXPercent;
  double? tapYPercent;

  // ── Sequence ─────────────────────────────────────────────────────────────
  late List<String> orderedItemUuids;

  StudentAnswerEmbedded();

  factory StudentAnswerEmbedded.empty(String questionUuid) {
    return StudentAnswerEmbedded()
      ..questionUuid = questionUuid
      ..isCorrect = false
      ..pointsAwarded = 0
      ..answeredAt = DateTime.now().millisecondsSinceEpoch
      ..selectedOptionUuids = []
      ..matchedPairJson = []
      ..tapXPercent = null
      ..tapYPercent = null
      ..orderedItemUuids = [];
  }

  Map<String, dynamic> toJson() => {
        'questionUuid': questionUuid,
        'isCorrect': isCorrect,
        'pointsAwarded': pointsAwarded,
        'answeredAt': answeredAt,
        'selectedOptionUuids': selectedOptionUuids,
        'matchedPairJson': matchedPairJson,
        'tapXPercent': tapXPercent,
        'tapYPercent': tapYPercent,
        'orderedItemUuids': orderedItemUuids,
      };
}

/// A question embedded inside a QuizCollection document.
/// The [type] field is the discriminator: 'mcq' | 'matching' | 'hotspot' | 'sequence'.
/// Unused type-specific lists are always empty — never null.
@Embedded()
class QuestionEmbedded {
  late String uuid;
  late int orderIndex;

  /// Discriminator: 'mcq' | 'matching' | 'hotspot' | 'sequence'
  late String type;

  late String bodyText;
  String? bodyMediaUuid;

  late int points;

  /// null = inherit quiz-level time limit.
  int? timeLimitSeconds;

  /// Applies to MCQ only.
  late bool shuffleOptions;

  String? feedbackCorrect;
  String? feedbackIncorrect;

  // ── Type-specific content ─────────────────────────────────────────────────
  // Unused lists are always empty (never null) to keep the document shape uniform.

  late List<McqOptionEmbedded> mcqOptions;
  late List<MatchingPairEmbedded> matchingPairs;
  late List<MatchingDistractorEmbedded> matchingDistractors;
  late List<SequenceItemEmbedded> sequenceItems;
  late List<HotspotZoneEmbedded> hotspotZones;

  QuestionEmbedded();

  /// Creates a blank question of the given type with all lists initialised.
  factory QuestionEmbedded.blank({
    required String uuid,
    required int orderIndex,
    required String type,
  }) {
    return QuestionEmbedded()
      ..uuid = uuid
      ..orderIndex = orderIndex
      ..type = type
      ..bodyText = ''
      ..bodyMediaUuid = null
      ..points = 1
      ..timeLimitSeconds = null
      ..shuffleOptions = false
      ..feedbackCorrect = null
      ..feedbackIncorrect = null
      ..mcqOptions = []
      ..matchingPairs = []
      ..matchingDistractors = []
      ..sequenceItems = []
      ..hotspotZones = [];
  }

  Map<String, dynamic> toJson() => {
        'uuid': uuid,
        'orderIndex': orderIndex,
        'type': type,
        'bodyText': bodyText,
        'bodyMediaUuid': bodyMediaUuid,
        'points': points,
        'timeLimitSeconds': timeLimitSeconds,
        'shuffleOptions': shuffleOptions,
        'feedbackCorrect': feedbackCorrect,
        'feedbackIncorrect': feedbackIncorrect,
        'mcqOptions': mcqOptions.map((o) => o.toJson()).toList(),
        'matchingPairs': matchingPairs.map((p) => p.toJson()).toList(),
        'matchingDistractors':
            matchingDistractors.map((d) => d.toJson()).toList(),
        'sequenceItems': sequenceItems.map((s) => s.toJson()).toList(),
        'hotspotZones': hotspotZones.map((z) => z.toJson()).toList(),
      };

  factory QuestionEmbedded.fromJson(Map<String, dynamic> json) {
    return QuestionEmbedded()
      ..uuid = json['uuid'] as String? ?? ''
      ..orderIndex = json['orderIndex'] as int? ?? 0
      ..type = json['type'] as String? ?? 'mcq'
      ..bodyText = json['bodyText'] as String? ?? ''
      ..bodyMediaUuid = json['bodyMediaUuid'] as String?
      ..points = json['points'] as int? ?? 1
      ..timeLimitSeconds = json['timeLimitSeconds'] as int?
      ..shuffleOptions = json['shuffleOptions'] as bool? ?? false
      ..feedbackCorrect = json['feedbackCorrect'] as String?
      ..feedbackIncorrect = json['feedbackIncorrect'] as String?
      ..mcqOptions = (json['mcqOptions'] as List<dynamic>? ?? [])
          .map((o) => McqOptionEmbedded.fromJson(o as Map<String, dynamic>))
          .toList()
      ..matchingPairs = (json['matchingPairs'] as List<dynamic>? ?? [])
          .map((p) => MatchingPairEmbedded.fromJson(p as Map<String, dynamic>))
          .toList()
      ..matchingDistractors =
          (json['matchingDistractors'] as List<dynamic>? ?? [])
              .map((d) => MatchingDistractorEmbedded.fromJson(
                  d as Map<String, dynamic>))
              .toList()
      ..sequenceItems = (json['sequenceItems'] as List<dynamic>? ?? [])
          .map((s) => SequenceItemEmbedded.fromJson(s as Map<String, dynamic>))
          .toList()
      ..hotspotZones = (json['hotspotZones'] as List<dynamic>? ?? [])
          .map((z) => HotspotZoneEmbedded.fromJson(z as Map<String, dynamic>))
          .toList();
  }
}

/// Top-level Isar collection representing a complete quiz.
/// The shape of this document is identical to the .quiz manifest.json
/// and the JSON import schema — no separate DTO needed.
@Collection()
class QuizCollection {
  /// Internal Isar auto-increment ID. Never exposed to UI or serialized.
  Id id = Isar.autoIncrement;

  /// Stable cross-device UUID (v4). Used in routes, archives, and answer docs.
  @Index(unique: true)
  late String uuid;

  @Index()
  late String title;

  String? description;
  String? categoryTag;

  /// null = no time limit.
  int? timeLimitSeconds;

  late int passingScorePercent;
  late bool shuffleQuestions;
  late bool allowReview;

  /// 'draft' | 'ready' | 'archived'
  @Index()
  late String status;

  /// Unix timestamp in milliseconds.
  @Index()
  late int createdAt;

  late int updatedAt;

  /// All questions embedded directly — no foreign key, no join needed.
  late List<QuestionEmbedded> questions;

  QuizCollection();

  /// Creates a new blank quiz with sensible defaults.
  factory QuizCollection.blank({
    required String uuid,
    required String title,
  }) {
    final now = DateTime.now().millisecondsSinceEpoch;
    return QuizCollection()
      ..uuid = uuid
      ..title = title
      ..description = null
      ..categoryTag = null
      ..timeLimitSeconds = null
      ..passingScorePercent = 70
      ..shuffleQuestions = false
      ..allowReview = true
      ..status = 'draft'
      ..createdAt = now
      ..updatedAt = now
      ..questions = [];
  }

  /// Serializes to JSON. Shape is identical to .quiz manifest and import schema.
  Map<String, dynamic> toJson() => {
        'uuid': uuid,
        'title': title,
        'description': description,
        'categoryTag': categoryTag,
        'timeLimitSeconds': timeLimitSeconds,
        'passingScorePercent': passingScorePercent,
        'shuffleQuestions': shuffleQuestions,
        'allowReview': allowReview,
        'status': status,
        'createdAt': createdAt,
        'updatedAt': updatedAt,
        'questions': questions.map((q) => q.toJson()).toList(),
      };

  /// Deserializes from JSON. Used by both .quiz import and JSON bulk import.
  factory QuizCollection.fromJson(Map<String, dynamic> json) {
    final now = DateTime.now().millisecondsSinceEpoch;
    return QuizCollection()
      ..uuid = json['uuid'] as String? ?? ''
      ..title = json['title'] as String? ?? 'Untitled Quiz'
      ..description = json['description'] as String?
      ..categoryTag = json['categoryTag'] as String?
      ..timeLimitSeconds = json['timeLimitSeconds'] as int?
      ..passingScorePercent = json['passingScorePercent'] as int? ?? 70
      ..shuffleQuestions = json['shuffleQuestions'] as bool? ?? false
      ..allowReview = json['allowReview'] as bool? ?? true
      ..status = json['status'] as String? ?? 'draft'
      ..createdAt = json['createdAt'] as int? ?? now
      ..updatedAt = json['updatedAt'] as int? ?? now
      ..questions = (json['questions'] as List<dynamic>? ?? [])
          .map((q) => QuestionEmbedded.fromJson(q as Map<String, dynamic>))
          .toList();
  }

  QuizCollection copyWith({
    String? uuid,
    String? title,
    String? description,
    String? categoryTag,
    int? timeLimitSeconds,
    int? passingScorePercent,
    bool? shuffleQuestions,
    bool? allowReview,
    String? status,
    int? createdAt,
    int? updatedAt,
    List<QuestionEmbedded>? questions,
  }) {
    return QuizCollection()
      ..id = id
      ..uuid = uuid ?? this.uuid
      ..title = title ?? this.title
      ..description = description ?? this.description
      ..categoryTag = categoryTag ?? this.categoryTag
      ..timeLimitSeconds = timeLimitSeconds ?? this.timeLimitSeconds
      ..passingScorePercent = passingScorePercent ?? this.passingScorePercent
      ..shuffleQuestions = shuffleQuestions ?? this.shuffleQuestions
      ..allowReview = allowReview ?? this.allowReview
      ..status = status ?? this.status
      ..createdAt = createdAt ?? this.createdAt
      ..updatedAt = updatedAt ?? this.updatedAt
      ..questions = questions ?? this.questions;
  }
}
