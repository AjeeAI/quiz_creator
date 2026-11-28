// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_collection.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetQuizCollectionCollection on Isar {
  IsarCollection<QuizCollection> get quizCollections => this.collection();
}

const QuizCollectionSchema = CollectionSchema(
  name: r'QuizCollection',
  id: -975129323097503721,
  properties: {
    r'allowReview': PropertySchema(
      id: 0,
      name: r'allowReview',
      type: IsarType.bool,
    ),
    r'categoryTag': PropertySchema(
      id: 1,
      name: r'categoryTag',
      type: IsarType.string,
    ),
    r'createdAt': PropertySchema(
      id: 2,
      name: r'createdAt',
      type: IsarType.long,
    ),
    r'description': PropertySchema(
      id: 3,
      name: r'description',
      type: IsarType.string,
    ),
    r'passingScorePercent': PropertySchema(
      id: 4,
      name: r'passingScorePercent',
      type: IsarType.long,
    ),
    r'questions': PropertySchema(
      id: 5,
      name: r'questions',
      type: IsarType.objectList,
      target: r'QuestionEmbedded',
    ),
    r'shuffleQuestions': PropertySchema(
      id: 6,
      name: r'shuffleQuestions',
      type: IsarType.bool,
    ),
    r'status': PropertySchema(
      id: 7,
      name: r'status',
      type: IsarType.string,
    ),
    r'timeLimitSeconds': PropertySchema(
      id: 8,
      name: r'timeLimitSeconds',
      type: IsarType.long,
    ),
    r'title': PropertySchema(
      id: 9,
      name: r'title',
      type: IsarType.string,
    ),
    r'updatedAt': PropertySchema(
      id: 10,
      name: r'updatedAt',
      type: IsarType.long,
    ),
    r'uuid': PropertySchema(
      id: 11,
      name: r'uuid',
      type: IsarType.string,
    )
  },
  estimateSize: _quizCollectionEstimateSize,
  serialize: _quizCollectionSerialize,
  deserialize: _quizCollectionDeserialize,
  deserializeProp: _quizCollectionDeserializeProp,
  idName: r'id',
  indexes: {
    r'uuid': IndexSchema(
      id: 2134397340427724972,
      name: r'uuid',
      unique: true,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'uuid',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    ),
    r'title': IndexSchema(
      id: -7636685945352118059,
      name: r'title',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'title',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    ),
    r'status': IndexSchema(
      id: -107785170620420283,
      name: r'status',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'status',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    ),
    r'createdAt': IndexSchema(
      id: -3433535483987302584,
      name: r'createdAt',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'createdAt',
          type: IndexType.value,
          caseSensitive: false,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {
    r'QuestionEmbedded': QuestionEmbeddedSchema,
    r'McqOptionEmbedded': McqOptionEmbeddedSchema,
    r'MatchingPairEmbedded': MatchingPairEmbeddedSchema,
    r'MatchingDistractorEmbedded': MatchingDistractorEmbeddedSchema,
    r'SequenceItemEmbedded': SequenceItemEmbeddedSchema,
    r'HotspotZoneEmbedded': HotspotZoneEmbeddedSchema
  },
  getId: _quizCollectionGetId,
  getLinks: _quizCollectionGetLinks,
  attach: _quizCollectionAttach,
  version: '3.4.1',
);

int _quizCollectionEstimateSize(
  QuizCollection object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.categoryTag;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.description;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.questions.length * 3;
  {
    final offsets = allOffsets[QuestionEmbedded]!;
    for (var i = 0; i < object.questions.length; i++) {
      final value = object.questions[i];
      bytesCount +=
          QuestionEmbeddedSchema.estimateSize(value, offsets, allOffsets);
    }
  }
  bytesCount += 3 + object.status.length * 3;
  bytesCount += 3 + object.title.length * 3;
  bytesCount += 3 + object.uuid.length * 3;
  return bytesCount;
}

void _quizCollectionSerialize(
  QuizCollection object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeBool(offsets[0], object.allowReview);
  writer.writeString(offsets[1], object.categoryTag);
  writer.writeLong(offsets[2], object.createdAt);
  writer.writeString(offsets[3], object.description);
  writer.writeLong(offsets[4], object.passingScorePercent);
  writer.writeObjectList<QuestionEmbedded>(
    offsets[5],
    allOffsets,
    QuestionEmbeddedSchema.serialize,
    object.questions,
  );
  writer.writeBool(offsets[6], object.shuffleQuestions);
  writer.writeString(offsets[7], object.status);
  writer.writeLong(offsets[8], object.timeLimitSeconds);
  writer.writeString(offsets[9], object.title);
  writer.writeLong(offsets[10], object.updatedAt);
  writer.writeString(offsets[11], object.uuid);
}

QuizCollection _quizCollectionDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = QuizCollection();
  object.allowReview = reader.readBool(offsets[0]);
  object.categoryTag = reader.readStringOrNull(offsets[1]);
  object.createdAt = reader.readLong(offsets[2]);
  object.description = reader.readStringOrNull(offsets[3]);
  object.id = id;
  object.passingScorePercent = reader.readLong(offsets[4]);
  object.questions = reader.readObjectList<QuestionEmbedded>(
        offsets[5],
        QuestionEmbeddedSchema.deserialize,
        allOffsets,
        QuestionEmbedded(),
      ) ??
      [];
  object.shuffleQuestions = reader.readBool(offsets[6]);
  object.status = reader.readString(offsets[7]);
  object.timeLimitSeconds = reader.readLongOrNull(offsets[8]);
  object.title = reader.readString(offsets[9]);
  object.updatedAt = reader.readLong(offsets[10]);
  object.uuid = reader.readString(offsets[11]);
  return object;
}

P _quizCollectionDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readBool(offset)) as P;
    case 1:
      return (reader.readStringOrNull(offset)) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readStringOrNull(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readObjectList<QuestionEmbedded>(
            offset,
            QuestionEmbeddedSchema.deserialize,
            allOffsets,
            QuestionEmbedded(),
          ) ??
          []) as P;
    case 6:
      return (reader.readBool(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (reader.readLongOrNull(offset)) as P;
    case 9:
      return (reader.readString(offset)) as P;
    case 10:
      return (reader.readLong(offset)) as P;
    case 11:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _quizCollectionGetId(QuizCollection object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _quizCollectionGetLinks(QuizCollection object) {
  return [];
}

void _quizCollectionAttach(
    IsarCollection<dynamic> col, Id id, QuizCollection object) {
  object.id = id;
}

extension QuizCollectionByIndex on IsarCollection<QuizCollection> {
  Future<QuizCollection?> getByUuid(String uuid) {
    return getByIndex(r'uuid', [uuid]);
  }

  QuizCollection? getByUuidSync(String uuid) {
    return getByIndexSync(r'uuid', [uuid]);
  }

  Future<bool> deleteByUuid(String uuid) {
    return deleteByIndex(r'uuid', [uuid]);
  }

  bool deleteByUuidSync(String uuid) {
    return deleteByIndexSync(r'uuid', [uuid]);
  }

  Future<List<QuizCollection?>> getAllByUuid(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return getAllByIndex(r'uuid', values);
  }

  List<QuizCollection?> getAllByUuidSync(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'uuid', values);
  }

  Future<int> deleteAllByUuid(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'uuid', values);
  }

  int deleteAllByUuidSync(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'uuid', values);
  }

  Future<Id> putByUuid(QuizCollection object) {
    return putByIndex(r'uuid', object);
  }

  Id putByUuidSync(QuizCollection object, {bool saveLinks = true}) {
    return putByIndexSync(r'uuid', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByUuid(List<QuizCollection> objects) {
    return putAllByIndex(r'uuid', objects);
  }

  List<Id> putAllByUuidSync(List<QuizCollection> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'uuid', objects, saveLinks: saveLinks);
  }
}

extension QuizCollectionQueryWhereSort
    on QueryBuilder<QuizCollection, QuizCollection, QWhere> {
  QueryBuilder<QuizCollection, QuizCollection, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterWhere> anyCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'createdAt'),
      );
    });
  }
}

extension QuizCollectionQueryWhere
    on QueryBuilder<QuizCollection, QuizCollection, QWhereClause> {
  QueryBuilder<QuizCollection, QuizCollection, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterWhereClause> idNotEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterWhereClause> idGreaterThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterWhereClause> idLessThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterWhereClause> uuidEqualTo(
      String uuid) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'uuid',
        value: [uuid],
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterWhereClause>
      uuidNotEqualTo(String uuid) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'uuid',
              lower: [],
              upper: [uuid],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'uuid',
              lower: [uuid],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'uuid',
              lower: [uuid],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'uuid',
              lower: [],
              upper: [uuid],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterWhereClause> titleEqualTo(
      String title) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'title',
        value: [title],
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterWhereClause>
      titleNotEqualTo(String title) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'title',
              lower: [],
              upper: [title],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'title',
              lower: [title],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'title',
              lower: [title],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'title',
              lower: [],
              upper: [title],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterWhereClause> statusEqualTo(
      String status) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'status',
        value: [status],
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterWhereClause>
      statusNotEqualTo(String status) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'status',
              lower: [],
              upper: [status],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'status',
              lower: [status],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'status',
              lower: [status],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'status',
              lower: [],
              upper: [status],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterWhereClause>
      createdAtEqualTo(int createdAt) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'createdAt',
        value: [createdAt],
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterWhereClause>
      createdAtNotEqualTo(int createdAt) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'createdAt',
              lower: [],
              upper: [createdAt],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'createdAt',
              lower: [createdAt],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'createdAt',
              lower: [createdAt],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'createdAt',
              lower: [],
              upper: [createdAt],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterWhereClause>
      createdAtGreaterThan(
    int createdAt, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'createdAt',
        lower: [createdAt],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterWhereClause>
      createdAtLessThan(
    int createdAt, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'createdAt',
        lower: [],
        upper: [createdAt],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterWhereClause>
      createdAtBetween(
    int lowerCreatedAt,
    int upperCreatedAt, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'createdAt',
        lower: [lowerCreatedAt],
        includeLower: includeLower,
        upper: [upperCreatedAt],
        includeUpper: includeUpper,
      ));
    });
  }
}

extension QuizCollectionQueryFilter
    on QueryBuilder<QuizCollection, QuizCollection, QFilterCondition> {
  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      allowReviewEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'allowReview',
        value: value,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      categoryTagIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'categoryTag',
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      categoryTagIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'categoryTag',
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      categoryTagEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'categoryTag',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      categoryTagGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'categoryTag',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      categoryTagLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'categoryTag',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      categoryTagBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'categoryTag',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      categoryTagStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'categoryTag',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      categoryTagEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'categoryTag',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      categoryTagContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'categoryTag',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      categoryTagMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'categoryTag',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      categoryTagIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'categoryTag',
        value: '',
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      categoryTagIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'categoryTag',
        value: '',
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      createdAtEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      createdAtGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      createdAtLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      createdAtBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'createdAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      descriptionIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'description',
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      descriptionIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'description',
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      descriptionEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      descriptionGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      descriptionLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      descriptionBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'description',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      descriptionStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      descriptionEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      descriptionContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      descriptionMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'description',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      descriptionIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'description',
        value: '',
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      descriptionIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'description',
        value: '',
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      passingScorePercentEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'passingScorePercent',
        value: value,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      passingScorePercentGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'passingScorePercent',
        value: value,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      passingScorePercentLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'passingScorePercent',
        value: value,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      passingScorePercentBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'passingScorePercent',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      questionsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'questions',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      questionsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'questions',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      questionsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'questions',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      questionsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'questions',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      questionsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'questions',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      questionsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'questions',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      shuffleQuestionsEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'shuffleQuestions',
        value: value,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      statusEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      statusGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      statusLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      statusBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'status',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      statusStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      statusEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      statusContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      statusMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'status',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      statusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'status',
        value: '',
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      statusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'status',
        value: '',
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      timeLimitSecondsIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'timeLimitSeconds',
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      timeLimitSecondsIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'timeLimitSeconds',
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      timeLimitSecondsEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'timeLimitSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      timeLimitSecondsGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'timeLimitSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      timeLimitSecondsLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'timeLimitSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      timeLimitSecondsBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'timeLimitSeconds',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      titleEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      titleGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      titleLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      titleBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'title',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      titleStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      titleEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      titleContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      titleMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'title',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      titleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'title',
        value: '',
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      titleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'title',
        value: '',
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      updatedAtEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'updatedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      updatedAtGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'updatedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      updatedAtLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'updatedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      updatedAtBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'updatedAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      uuidEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      uuidGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      uuidLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      uuidBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'uuid',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      uuidStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      uuidEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      uuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      uuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'uuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      uuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: '',
      ));
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      uuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'uuid',
        value: '',
      ));
    });
  }
}

extension QuizCollectionQueryObject
    on QueryBuilder<QuizCollection, QuizCollection, QFilterCondition> {
  QueryBuilder<QuizCollection, QuizCollection, QAfterFilterCondition>
      questionsElement(FilterQuery<QuestionEmbedded> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'questions');
    });
  }
}

extension QuizCollectionQueryLinks
    on QueryBuilder<QuizCollection, QuizCollection, QFilterCondition> {}

extension QuizCollectionQuerySortBy
    on QueryBuilder<QuizCollection, QuizCollection, QSortBy> {
  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      sortByAllowReview() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'allowReview', Sort.asc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      sortByAllowReviewDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'allowReview', Sort.desc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      sortByCategoryTag() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'categoryTag', Sort.asc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      sortByCategoryTagDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'categoryTag', Sort.desc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy> sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      sortByDescription() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.asc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      sortByDescriptionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.desc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      sortByPassingScorePercent() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'passingScorePercent', Sort.asc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      sortByPassingScorePercentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'passingScorePercent', Sort.desc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      sortByShuffleQuestions() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shuffleQuestions', Sort.asc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      sortByShuffleQuestionsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shuffleQuestions', Sort.desc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy> sortByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      sortByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      sortByTimeLimitSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timeLimitSeconds', Sort.asc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      sortByTimeLimitSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timeLimitSeconds', Sort.desc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy> sortByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy> sortByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy> sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy> sortByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy> sortByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }
}

extension QuizCollectionQuerySortThenBy
    on QueryBuilder<QuizCollection, QuizCollection, QSortThenBy> {
  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      thenByAllowReview() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'allowReview', Sort.asc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      thenByAllowReviewDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'allowReview', Sort.desc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      thenByCategoryTag() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'categoryTag', Sort.asc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      thenByCategoryTagDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'categoryTag', Sort.desc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy> thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      thenByDescription() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.asc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      thenByDescriptionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.desc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      thenByPassingScorePercent() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'passingScorePercent', Sort.asc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      thenByPassingScorePercentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'passingScorePercent', Sort.desc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      thenByShuffleQuestions() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shuffleQuestions', Sort.asc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      thenByShuffleQuestionsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shuffleQuestions', Sort.desc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy> thenByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      thenByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      thenByTimeLimitSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timeLimitSeconds', Sort.asc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      thenByTimeLimitSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timeLimitSeconds', Sort.desc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy> thenByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy> thenByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy> thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy>
      thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy> thenByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QAfterSortBy> thenByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }
}

extension QuizCollectionQueryWhereDistinct
    on QueryBuilder<QuizCollection, QuizCollection, QDistinct> {
  QueryBuilder<QuizCollection, QuizCollection, QDistinct>
      distinctByAllowReview() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'allowReview');
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QDistinct> distinctByCategoryTag(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'categoryTag', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QDistinct>
      distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QDistinct> distinctByDescription(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'description', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QDistinct>
      distinctByPassingScorePercent() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'passingScorePercent');
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QDistinct>
      distinctByShuffleQuestions() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'shuffleQuestions');
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QDistinct> distinctByStatus(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'status', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QDistinct>
      distinctByTimeLimitSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'timeLimitSeconds');
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QDistinct> distinctByTitle(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'title', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QDistinct>
      distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }

  QueryBuilder<QuizCollection, QuizCollection, QDistinct> distinctByUuid(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'uuid', caseSensitive: caseSensitive);
    });
  }
}

extension QuizCollectionQueryProperty
    on QueryBuilder<QuizCollection, QuizCollection, QQueryProperty> {
  QueryBuilder<QuizCollection, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<QuizCollection, bool, QQueryOperations> allowReviewProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'allowReview');
    });
  }

  QueryBuilder<QuizCollection, String?, QQueryOperations>
      categoryTagProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'categoryTag');
    });
  }

  QueryBuilder<QuizCollection, int, QQueryOperations> createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<QuizCollection, String?, QQueryOperations>
      descriptionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'description');
    });
  }

  QueryBuilder<QuizCollection, int, QQueryOperations>
      passingScorePercentProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'passingScorePercent');
    });
  }

  QueryBuilder<QuizCollection, List<QuestionEmbedded>, QQueryOperations>
      questionsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'questions');
    });
  }

  QueryBuilder<QuizCollection, bool, QQueryOperations>
      shuffleQuestionsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'shuffleQuestions');
    });
  }

  QueryBuilder<QuizCollection, String, QQueryOperations> statusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'status');
    });
  }

  QueryBuilder<QuizCollection, int?, QQueryOperations>
      timeLimitSecondsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'timeLimitSeconds');
    });
  }

  QueryBuilder<QuizCollection, String, QQueryOperations> titleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'title');
    });
  }

  QueryBuilder<QuizCollection, int, QQueryOperations> updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }

  QueryBuilder<QuizCollection, String, QQueryOperations> uuidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'uuid');
    });
  }
}

// **************************************************************************
// IsarEmbeddedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

const McqOptionEmbeddedSchema = Schema(
  name: r'McqOptionEmbedded',
  id: 1703755783700018735,
  properties: {
    r'isCorrect': PropertySchema(
      id: 0,
      name: r'isCorrect',
      type: IsarType.bool,
    ),
    r'mediaUuid': PropertySchema(
      id: 1,
      name: r'mediaUuid',
      type: IsarType.string,
    ),
    r'orderIndex': PropertySchema(
      id: 2,
      name: r'orderIndex',
      type: IsarType.long,
    ),
    r'text': PropertySchema(
      id: 3,
      name: r'text',
      type: IsarType.string,
    ),
    r'uuid': PropertySchema(
      id: 4,
      name: r'uuid',
      type: IsarType.string,
    )
  },
  estimateSize: _mcqOptionEmbeddedEstimateSize,
  serialize: _mcqOptionEmbeddedSerialize,
  deserialize: _mcqOptionEmbeddedDeserialize,
  deserializeProp: _mcqOptionEmbeddedDeserializeProp,
);

int _mcqOptionEmbeddedEstimateSize(
  McqOptionEmbedded object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.mediaUuid;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.text.length * 3;
  bytesCount += 3 + object.uuid.length * 3;
  return bytesCount;
}

void _mcqOptionEmbeddedSerialize(
  McqOptionEmbedded object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeBool(offsets[0], object.isCorrect);
  writer.writeString(offsets[1], object.mediaUuid);
  writer.writeLong(offsets[2], object.orderIndex);
  writer.writeString(offsets[3], object.text);
  writer.writeString(offsets[4], object.uuid);
}

McqOptionEmbedded _mcqOptionEmbeddedDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = McqOptionEmbedded();
  object.isCorrect = reader.readBool(offsets[0]);
  object.mediaUuid = reader.readStringOrNull(offsets[1]);
  object.orderIndex = reader.readLong(offsets[2]);
  object.text = reader.readString(offsets[3]);
  object.uuid = reader.readString(offsets[4]);
  return object;
}

P _mcqOptionEmbeddedDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readBool(offset)) as P;
    case 1:
      return (reader.readStringOrNull(offset)) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension McqOptionEmbeddedQueryFilter
    on QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QFilterCondition> {
  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      isCorrectEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isCorrect',
        value: value,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      mediaUuidIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'mediaUuid',
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      mediaUuidIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'mediaUuid',
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      mediaUuidEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'mediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      mediaUuidGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'mediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      mediaUuidLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'mediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      mediaUuidBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'mediaUuid',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      mediaUuidStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'mediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      mediaUuidEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'mediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      mediaUuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'mediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      mediaUuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'mediaUuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      mediaUuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'mediaUuid',
        value: '',
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      mediaUuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'mediaUuid',
        value: '',
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      orderIndexEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'orderIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      orderIndexGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'orderIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      orderIndexLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'orderIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      orderIndexBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'orderIndex',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      textEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'text',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      textGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'text',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      textLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'text',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      textBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'text',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      textStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'text',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      textEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'text',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      textContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'text',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      textMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'text',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      textIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'text',
        value: '',
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      textIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'text',
        value: '',
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      uuidEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      uuidGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      uuidLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      uuidBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'uuid',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      uuidStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      uuidEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      uuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      uuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'uuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      uuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: '',
      ));
    });
  }

  QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QAfterFilterCondition>
      uuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'uuid',
        value: '',
      ));
    });
  }
}

extension McqOptionEmbeddedQueryObject
    on QueryBuilder<McqOptionEmbedded, McqOptionEmbedded, QFilterCondition> {}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

const MatchingPairEmbeddedSchema = Schema(
  name: r'MatchingPairEmbedded',
  id: 5755586579840986190,
  properties: {
    r'orderIndex': PropertySchema(
      id: 0,
      name: r'orderIndex',
      type: IsarType.long,
    ),
    r'promptMediaUuid': PropertySchema(
      id: 1,
      name: r'promptMediaUuid',
      type: IsarType.string,
    ),
    r'promptText': PropertySchema(
      id: 2,
      name: r'promptText',
      type: IsarType.string,
    ),
    r'responseMediaUuid': PropertySchema(
      id: 3,
      name: r'responseMediaUuid',
      type: IsarType.string,
    ),
    r'responseText': PropertySchema(
      id: 4,
      name: r'responseText',
      type: IsarType.string,
    ),
    r'uuid': PropertySchema(
      id: 5,
      name: r'uuid',
      type: IsarType.string,
    )
  },
  estimateSize: _matchingPairEmbeddedEstimateSize,
  serialize: _matchingPairEmbeddedSerialize,
  deserialize: _matchingPairEmbeddedDeserialize,
  deserializeProp: _matchingPairEmbeddedDeserializeProp,
);

int _matchingPairEmbeddedEstimateSize(
  MatchingPairEmbedded object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.promptMediaUuid;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.promptText.length * 3;
  {
    final value = object.responseMediaUuid;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.responseText.length * 3;
  bytesCount += 3 + object.uuid.length * 3;
  return bytesCount;
}

void _matchingPairEmbeddedSerialize(
  MatchingPairEmbedded object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.orderIndex);
  writer.writeString(offsets[1], object.promptMediaUuid);
  writer.writeString(offsets[2], object.promptText);
  writer.writeString(offsets[3], object.responseMediaUuid);
  writer.writeString(offsets[4], object.responseText);
  writer.writeString(offsets[5], object.uuid);
}

MatchingPairEmbedded _matchingPairEmbeddedDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = MatchingPairEmbedded();
  object.orderIndex = reader.readLong(offsets[0]);
  object.promptMediaUuid = reader.readStringOrNull(offsets[1]);
  object.promptText = reader.readString(offsets[2]);
  object.responseMediaUuid = reader.readStringOrNull(offsets[3]);
  object.responseText = reader.readString(offsets[4]);
  object.uuid = reader.readString(offsets[5]);
  return object;
}

P _matchingPairEmbeddedDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readStringOrNull(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readStringOrNull(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension MatchingPairEmbeddedQueryFilter on QueryBuilder<MatchingPairEmbedded,
    MatchingPairEmbedded, QFilterCondition> {
  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> orderIndexEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'orderIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> orderIndexGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'orderIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> orderIndexLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'orderIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> orderIndexBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'orderIndex',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> promptMediaUuidIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'promptMediaUuid',
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> promptMediaUuidIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'promptMediaUuid',
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> promptMediaUuidEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'promptMediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> promptMediaUuidGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'promptMediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> promptMediaUuidLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'promptMediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> promptMediaUuidBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'promptMediaUuid',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> promptMediaUuidStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'promptMediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> promptMediaUuidEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'promptMediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
          QAfterFilterCondition>
      promptMediaUuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'promptMediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
          QAfterFilterCondition>
      promptMediaUuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'promptMediaUuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> promptMediaUuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'promptMediaUuid',
        value: '',
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> promptMediaUuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'promptMediaUuid',
        value: '',
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> promptTextEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'promptText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> promptTextGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'promptText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> promptTextLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'promptText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> promptTextBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'promptText',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> promptTextStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'promptText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> promptTextEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'promptText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
          QAfterFilterCondition>
      promptTextContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'promptText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
          QAfterFilterCondition>
      promptTextMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'promptText',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> promptTextIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'promptText',
        value: '',
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> promptTextIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'promptText',
        value: '',
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> responseMediaUuidIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'responseMediaUuid',
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> responseMediaUuidIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'responseMediaUuid',
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> responseMediaUuidEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'responseMediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> responseMediaUuidGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'responseMediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> responseMediaUuidLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'responseMediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> responseMediaUuidBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'responseMediaUuid',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> responseMediaUuidStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'responseMediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> responseMediaUuidEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'responseMediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
          QAfterFilterCondition>
      responseMediaUuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'responseMediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
          QAfterFilterCondition>
      responseMediaUuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'responseMediaUuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> responseMediaUuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'responseMediaUuid',
        value: '',
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> responseMediaUuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'responseMediaUuid',
        value: '',
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> responseTextEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'responseText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> responseTextGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'responseText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> responseTextLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'responseText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> responseTextBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'responseText',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> responseTextStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'responseText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> responseTextEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'responseText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
          QAfterFilterCondition>
      responseTextContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'responseText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
          QAfterFilterCondition>
      responseTextMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'responseText',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> responseTextIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'responseText',
        value: '',
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> responseTextIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'responseText',
        value: '',
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> uuidEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> uuidGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> uuidLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> uuidBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'uuid',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> uuidStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> uuidEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
          QAfterFilterCondition>
      uuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
          QAfterFilterCondition>
      uuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'uuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> uuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: '',
      ));
    });
  }

  QueryBuilder<MatchingPairEmbedded, MatchingPairEmbedded,
      QAfterFilterCondition> uuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'uuid',
        value: '',
      ));
    });
  }
}

extension MatchingPairEmbeddedQueryObject on QueryBuilder<MatchingPairEmbedded,
    MatchingPairEmbedded, QFilterCondition> {}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

const MatchingDistractorEmbeddedSchema = Schema(
  name: r'MatchingDistractorEmbedded',
  id: -1923757735508211349,
  properties: {
    r'mediaUuid': PropertySchema(
      id: 0,
      name: r'mediaUuid',
      type: IsarType.string,
    ),
    r'text': PropertySchema(
      id: 1,
      name: r'text',
      type: IsarType.string,
    ),
    r'uuid': PropertySchema(
      id: 2,
      name: r'uuid',
      type: IsarType.string,
    )
  },
  estimateSize: _matchingDistractorEmbeddedEstimateSize,
  serialize: _matchingDistractorEmbeddedSerialize,
  deserialize: _matchingDistractorEmbeddedDeserialize,
  deserializeProp: _matchingDistractorEmbeddedDeserializeProp,
);

int _matchingDistractorEmbeddedEstimateSize(
  MatchingDistractorEmbedded object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.mediaUuid;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.text.length * 3;
  bytesCount += 3 + object.uuid.length * 3;
  return bytesCount;
}

void _matchingDistractorEmbeddedSerialize(
  MatchingDistractorEmbedded object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.mediaUuid);
  writer.writeString(offsets[1], object.text);
  writer.writeString(offsets[2], object.uuid);
}

MatchingDistractorEmbedded _matchingDistractorEmbeddedDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = MatchingDistractorEmbedded();
  object.mediaUuid = reader.readStringOrNull(offsets[0]);
  object.text = reader.readString(offsets[1]);
  object.uuid = reader.readString(offsets[2]);
  return object;
}

P _matchingDistractorEmbeddedDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringOrNull(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension MatchingDistractorEmbeddedQueryFilter on QueryBuilder<
    MatchingDistractorEmbedded, MatchingDistractorEmbedded, QFilterCondition> {
  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
      QAfterFilterCondition> mediaUuidIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'mediaUuid',
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
      QAfterFilterCondition> mediaUuidIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'mediaUuid',
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
      QAfterFilterCondition> mediaUuidEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'mediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
      QAfterFilterCondition> mediaUuidGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'mediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
      QAfterFilterCondition> mediaUuidLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'mediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
      QAfterFilterCondition> mediaUuidBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'mediaUuid',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
      QAfterFilterCondition> mediaUuidStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'mediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
      QAfterFilterCondition> mediaUuidEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'mediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
          QAfterFilterCondition>
      mediaUuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'mediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
          QAfterFilterCondition>
      mediaUuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'mediaUuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
      QAfterFilterCondition> mediaUuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'mediaUuid',
        value: '',
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
      QAfterFilterCondition> mediaUuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'mediaUuid',
        value: '',
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
      QAfterFilterCondition> textEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'text',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
      QAfterFilterCondition> textGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'text',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
      QAfterFilterCondition> textLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'text',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
      QAfterFilterCondition> textBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'text',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
      QAfterFilterCondition> textStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'text',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
      QAfterFilterCondition> textEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'text',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
          QAfterFilterCondition>
      textContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'text',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
          QAfterFilterCondition>
      textMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'text',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
      QAfterFilterCondition> textIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'text',
        value: '',
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
      QAfterFilterCondition> textIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'text',
        value: '',
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
      QAfterFilterCondition> uuidEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
      QAfterFilterCondition> uuidGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
      QAfterFilterCondition> uuidLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
      QAfterFilterCondition> uuidBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'uuid',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
      QAfterFilterCondition> uuidStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
      QAfterFilterCondition> uuidEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
          QAfterFilterCondition>
      uuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
          QAfterFilterCondition>
      uuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'uuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
      QAfterFilterCondition> uuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: '',
      ));
    });
  }

  QueryBuilder<MatchingDistractorEmbedded, MatchingDistractorEmbedded,
      QAfterFilterCondition> uuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'uuid',
        value: '',
      ));
    });
  }
}

extension MatchingDistractorEmbeddedQueryObject on QueryBuilder<
    MatchingDistractorEmbedded, MatchingDistractorEmbedded, QFilterCondition> {}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

const SequenceItemEmbeddedSchema = Schema(
  name: r'SequenceItemEmbedded',
  id: 8624711571476384232,
  properties: {
    r'correctOrderIndex': PropertySchema(
      id: 0,
      name: r'correctOrderIndex',
      type: IsarType.long,
    ),
    r'mediaUuid': PropertySchema(
      id: 1,
      name: r'mediaUuid',
      type: IsarType.string,
    ),
    r'text': PropertySchema(
      id: 2,
      name: r'text',
      type: IsarType.string,
    ),
    r'uuid': PropertySchema(
      id: 3,
      name: r'uuid',
      type: IsarType.string,
    )
  },
  estimateSize: _sequenceItemEmbeddedEstimateSize,
  serialize: _sequenceItemEmbeddedSerialize,
  deserialize: _sequenceItemEmbeddedDeserialize,
  deserializeProp: _sequenceItemEmbeddedDeserializeProp,
);

int _sequenceItemEmbeddedEstimateSize(
  SequenceItemEmbedded object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.mediaUuid;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.text.length * 3;
  bytesCount += 3 + object.uuid.length * 3;
  return bytesCount;
}

void _sequenceItemEmbeddedSerialize(
  SequenceItemEmbedded object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.correctOrderIndex);
  writer.writeString(offsets[1], object.mediaUuid);
  writer.writeString(offsets[2], object.text);
  writer.writeString(offsets[3], object.uuid);
}

SequenceItemEmbedded _sequenceItemEmbeddedDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = SequenceItemEmbedded();
  object.correctOrderIndex = reader.readLong(offsets[0]);
  object.mediaUuid = reader.readStringOrNull(offsets[1]);
  object.text = reader.readString(offsets[2]);
  object.uuid = reader.readString(offsets[3]);
  return object;
}

P _sequenceItemEmbeddedDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readStringOrNull(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension SequenceItemEmbeddedQueryFilter on QueryBuilder<SequenceItemEmbedded,
    SequenceItemEmbedded, QFilterCondition> {
  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> correctOrderIndexEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'correctOrderIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> correctOrderIndexGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'correctOrderIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> correctOrderIndexLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'correctOrderIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> correctOrderIndexBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'correctOrderIndex',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> mediaUuidIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'mediaUuid',
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> mediaUuidIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'mediaUuid',
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> mediaUuidEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'mediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> mediaUuidGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'mediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> mediaUuidLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'mediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> mediaUuidBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'mediaUuid',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> mediaUuidStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'mediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> mediaUuidEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'mediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
          QAfterFilterCondition>
      mediaUuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'mediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
          QAfterFilterCondition>
      mediaUuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'mediaUuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> mediaUuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'mediaUuid',
        value: '',
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> mediaUuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'mediaUuid',
        value: '',
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> textEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'text',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> textGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'text',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> textLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'text',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> textBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'text',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> textStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'text',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> textEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'text',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
          QAfterFilterCondition>
      textContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'text',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
          QAfterFilterCondition>
      textMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'text',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> textIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'text',
        value: '',
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> textIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'text',
        value: '',
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> uuidEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> uuidGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> uuidLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> uuidBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'uuid',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> uuidStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> uuidEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
          QAfterFilterCondition>
      uuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
          QAfterFilterCondition>
      uuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'uuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> uuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: '',
      ));
    });
  }

  QueryBuilder<SequenceItemEmbedded, SequenceItemEmbedded,
      QAfterFilterCondition> uuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'uuid',
        value: '',
      ));
    });
  }
}

extension SequenceItemEmbeddedQueryObject on QueryBuilder<SequenceItemEmbedded,
    SequenceItemEmbedded, QFilterCondition> {}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

const HotspotZoneEmbeddedSchema = Schema(
  name: r'HotspotZoneEmbedded',
  id: 7034890530959886748,
  properties: {
    r'heightPercent': PropertySchema(
      id: 0,
      name: r'heightPercent',
      type: IsarType.double,
    ),
    r'isCorrect': PropertySchema(
      id: 1,
      name: r'isCorrect',
      type: IsarType.bool,
    ),
    r'label': PropertySchema(
      id: 2,
      name: r'label',
      type: IsarType.string,
    ),
    r'uuid': PropertySchema(
      id: 3,
      name: r'uuid',
      type: IsarType.string,
    ),
    r'widthPercent': PropertySchema(
      id: 4,
      name: r'widthPercent',
      type: IsarType.double,
    ),
    r'xPercent': PropertySchema(
      id: 5,
      name: r'xPercent',
      type: IsarType.double,
    ),
    r'yPercent': PropertySchema(
      id: 6,
      name: r'yPercent',
      type: IsarType.double,
    )
  },
  estimateSize: _hotspotZoneEmbeddedEstimateSize,
  serialize: _hotspotZoneEmbeddedSerialize,
  deserialize: _hotspotZoneEmbeddedDeserialize,
  deserializeProp: _hotspotZoneEmbeddedDeserializeProp,
);

int _hotspotZoneEmbeddedEstimateSize(
  HotspotZoneEmbedded object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.label.length * 3;
  bytesCount += 3 + object.uuid.length * 3;
  return bytesCount;
}

void _hotspotZoneEmbeddedSerialize(
  HotspotZoneEmbedded object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDouble(offsets[0], object.heightPercent);
  writer.writeBool(offsets[1], object.isCorrect);
  writer.writeString(offsets[2], object.label);
  writer.writeString(offsets[3], object.uuid);
  writer.writeDouble(offsets[4], object.widthPercent);
  writer.writeDouble(offsets[5], object.xPercent);
  writer.writeDouble(offsets[6], object.yPercent);
}

HotspotZoneEmbedded _hotspotZoneEmbeddedDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = HotspotZoneEmbedded();
  object.heightPercent = reader.readDouble(offsets[0]);
  object.isCorrect = reader.readBool(offsets[1]);
  object.label = reader.readString(offsets[2]);
  object.uuid = reader.readString(offsets[3]);
  object.widthPercent = reader.readDouble(offsets[4]);
  object.xPercent = reader.readDouble(offsets[5]);
  object.yPercent = reader.readDouble(offsets[6]);
  return object;
}

P _hotspotZoneEmbeddedDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDouble(offset)) as P;
    case 1:
      return (reader.readBool(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readDouble(offset)) as P;
    case 5:
      return (reader.readDouble(offset)) as P;
    case 6:
      return (reader.readDouble(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension HotspotZoneEmbeddedQueryFilter on QueryBuilder<HotspotZoneEmbedded,
    HotspotZoneEmbedded, QFilterCondition> {
  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      heightPercentEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'heightPercent',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      heightPercentGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'heightPercent',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      heightPercentLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'heightPercent',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      heightPercentBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'heightPercent',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      isCorrectEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isCorrect',
        value: value,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      labelEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'label',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      labelGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'label',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      labelLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'label',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      labelBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'label',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      labelStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'label',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      labelEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'label',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      labelContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'label',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      labelMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'label',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      labelIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'label',
        value: '',
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      labelIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'label',
        value: '',
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      uuidEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      uuidGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      uuidLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      uuidBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'uuid',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      uuidStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      uuidEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      uuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      uuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'uuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      uuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: '',
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      uuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'uuid',
        value: '',
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      widthPercentEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'widthPercent',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      widthPercentGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'widthPercent',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      widthPercentLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'widthPercent',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      widthPercentBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'widthPercent',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      xPercentEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'xPercent',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      xPercentGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'xPercent',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      xPercentLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'xPercent',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      xPercentBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'xPercent',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      yPercentEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'yPercent',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      yPercentGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'yPercent',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      yPercentLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'yPercent',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<HotspotZoneEmbedded, HotspotZoneEmbedded, QAfterFilterCondition>
      yPercentBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'yPercent',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }
}

extension HotspotZoneEmbeddedQueryObject on QueryBuilder<HotspotZoneEmbedded,
    HotspotZoneEmbedded, QFilterCondition> {}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

const StudentAnswerEmbeddedSchema = Schema(
  name: r'StudentAnswerEmbedded',
  id: -7961232956078936074,
  properties: {
    r'answeredAt': PropertySchema(
      id: 0,
      name: r'answeredAt',
      type: IsarType.long,
    ),
    r'isCorrect': PropertySchema(
      id: 1,
      name: r'isCorrect',
      type: IsarType.bool,
    ),
    r'matchedPairJson': PropertySchema(
      id: 2,
      name: r'matchedPairJson',
      type: IsarType.stringList,
    ),
    r'orderedItemUuids': PropertySchema(
      id: 3,
      name: r'orderedItemUuids',
      type: IsarType.stringList,
    ),
    r'pointsAwarded': PropertySchema(
      id: 4,
      name: r'pointsAwarded',
      type: IsarType.long,
    ),
    r'questionUuid': PropertySchema(
      id: 5,
      name: r'questionUuid',
      type: IsarType.string,
    ),
    r'selectedOptionUuids': PropertySchema(
      id: 6,
      name: r'selectedOptionUuids',
      type: IsarType.stringList,
    ),
    r'tapXPercent': PropertySchema(
      id: 7,
      name: r'tapXPercent',
      type: IsarType.double,
    ),
    r'tapYPercent': PropertySchema(
      id: 8,
      name: r'tapYPercent',
      type: IsarType.double,
    )
  },
  estimateSize: _studentAnswerEmbeddedEstimateSize,
  serialize: _studentAnswerEmbeddedSerialize,
  deserialize: _studentAnswerEmbeddedDeserialize,
  deserializeProp: _studentAnswerEmbeddedDeserializeProp,
);

int _studentAnswerEmbeddedEstimateSize(
  StudentAnswerEmbedded object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.matchedPairJson.length * 3;
  {
    for (var i = 0; i < object.matchedPairJson.length; i++) {
      final value = object.matchedPairJson[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.orderedItemUuids.length * 3;
  {
    for (var i = 0; i < object.orderedItemUuids.length; i++) {
      final value = object.orderedItemUuids[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.questionUuid.length * 3;
  bytesCount += 3 + object.selectedOptionUuids.length * 3;
  {
    for (var i = 0; i < object.selectedOptionUuids.length; i++) {
      final value = object.selectedOptionUuids[i];
      bytesCount += value.length * 3;
    }
  }
  return bytesCount;
}

void _studentAnswerEmbeddedSerialize(
  StudentAnswerEmbedded object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.answeredAt);
  writer.writeBool(offsets[1], object.isCorrect);
  writer.writeStringList(offsets[2], object.matchedPairJson);
  writer.writeStringList(offsets[3], object.orderedItemUuids);
  writer.writeLong(offsets[4], object.pointsAwarded);
  writer.writeString(offsets[5], object.questionUuid);
  writer.writeStringList(offsets[6], object.selectedOptionUuids);
  writer.writeDouble(offsets[7], object.tapXPercent);
  writer.writeDouble(offsets[8], object.tapYPercent);
}

StudentAnswerEmbedded _studentAnswerEmbeddedDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = StudentAnswerEmbedded();
  object.answeredAt = reader.readLong(offsets[0]);
  object.isCorrect = reader.readBool(offsets[1]);
  object.matchedPairJson = reader.readStringList(offsets[2]) ?? [];
  object.orderedItemUuids = reader.readStringList(offsets[3]) ?? [];
  object.pointsAwarded = reader.readLong(offsets[4]);
  object.questionUuid = reader.readString(offsets[5]);
  object.selectedOptionUuids = reader.readStringList(offsets[6]) ?? [];
  object.tapXPercent = reader.readDoubleOrNull(offsets[7]);
  object.tapYPercent = reader.readDoubleOrNull(offsets[8]);
  return object;
}

P _studentAnswerEmbeddedDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readBool(offset)) as P;
    case 2:
      return (reader.readStringList(offset) ?? []) as P;
    case 3:
      return (reader.readStringList(offset) ?? []) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readStringList(offset) ?? []) as P;
    case 7:
      return (reader.readDoubleOrNull(offset)) as P;
    case 8:
      return (reader.readDoubleOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension StudentAnswerEmbeddedQueryFilter on QueryBuilder<
    StudentAnswerEmbedded, StudentAnswerEmbedded, QFilterCondition> {
  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> answeredAtEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'answeredAt',
        value: value,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> answeredAtGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'answeredAt',
        value: value,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> answeredAtLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'answeredAt',
        value: value,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> answeredAtBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'answeredAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> isCorrectEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isCorrect',
        value: value,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> matchedPairJsonElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'matchedPairJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> matchedPairJsonElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'matchedPairJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> matchedPairJsonElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'matchedPairJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> matchedPairJsonElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'matchedPairJson',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> matchedPairJsonElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'matchedPairJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> matchedPairJsonElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'matchedPairJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
          QAfterFilterCondition>
      matchedPairJsonElementContains(String value,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'matchedPairJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
          QAfterFilterCondition>
      matchedPairJsonElementMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'matchedPairJson',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> matchedPairJsonElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'matchedPairJson',
        value: '',
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> matchedPairJsonElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'matchedPairJson',
        value: '',
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> matchedPairJsonLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'matchedPairJson',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> matchedPairJsonIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'matchedPairJson',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> matchedPairJsonIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'matchedPairJson',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> matchedPairJsonLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'matchedPairJson',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> matchedPairJsonLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'matchedPairJson',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> matchedPairJsonLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'matchedPairJson',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> orderedItemUuidsElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'orderedItemUuids',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> orderedItemUuidsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'orderedItemUuids',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> orderedItemUuidsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'orderedItemUuids',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> orderedItemUuidsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'orderedItemUuids',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> orderedItemUuidsElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'orderedItemUuids',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> orderedItemUuidsElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'orderedItemUuids',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
          QAfterFilterCondition>
      orderedItemUuidsElementContains(String value,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'orderedItemUuids',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
          QAfterFilterCondition>
      orderedItemUuidsElementMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'orderedItemUuids',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> orderedItemUuidsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'orderedItemUuids',
        value: '',
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> orderedItemUuidsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'orderedItemUuids',
        value: '',
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> orderedItemUuidsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'orderedItemUuids',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> orderedItemUuidsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'orderedItemUuids',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> orderedItemUuidsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'orderedItemUuids',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> orderedItemUuidsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'orderedItemUuids',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> orderedItemUuidsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'orderedItemUuids',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> orderedItemUuidsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'orderedItemUuids',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> pointsAwardedEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'pointsAwarded',
        value: value,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> pointsAwardedGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'pointsAwarded',
        value: value,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> pointsAwardedLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'pointsAwarded',
        value: value,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> pointsAwardedBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'pointsAwarded',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> questionUuidEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'questionUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> questionUuidGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'questionUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> questionUuidLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'questionUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> questionUuidBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'questionUuid',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> questionUuidStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'questionUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> questionUuidEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'questionUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
          QAfterFilterCondition>
      questionUuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'questionUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
          QAfterFilterCondition>
      questionUuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'questionUuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> questionUuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'questionUuid',
        value: '',
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> questionUuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'questionUuid',
        value: '',
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> selectedOptionUuidsElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'selectedOptionUuids',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> selectedOptionUuidsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'selectedOptionUuids',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> selectedOptionUuidsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'selectedOptionUuids',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> selectedOptionUuidsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'selectedOptionUuids',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> selectedOptionUuidsElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'selectedOptionUuids',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> selectedOptionUuidsElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'selectedOptionUuids',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
          QAfterFilterCondition>
      selectedOptionUuidsElementContains(String value,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'selectedOptionUuids',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
          QAfterFilterCondition>
      selectedOptionUuidsElementMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'selectedOptionUuids',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> selectedOptionUuidsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'selectedOptionUuids',
        value: '',
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> selectedOptionUuidsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'selectedOptionUuids',
        value: '',
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> selectedOptionUuidsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'selectedOptionUuids',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> selectedOptionUuidsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'selectedOptionUuids',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> selectedOptionUuidsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'selectedOptionUuids',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> selectedOptionUuidsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'selectedOptionUuids',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> selectedOptionUuidsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'selectedOptionUuids',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> selectedOptionUuidsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'selectedOptionUuids',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> tapXPercentIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'tapXPercent',
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> tapXPercentIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'tapXPercent',
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> tapXPercentEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'tapXPercent',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> tapXPercentGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'tapXPercent',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> tapXPercentLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'tapXPercent',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> tapXPercentBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'tapXPercent',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> tapYPercentIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'tapYPercent',
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> tapYPercentIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'tapYPercent',
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> tapYPercentEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'tapYPercent',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> tapYPercentGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'tapYPercent',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> tapYPercentLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'tapYPercent',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<StudentAnswerEmbedded, StudentAnswerEmbedded,
      QAfterFilterCondition> tapYPercentBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'tapYPercent',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }
}

extension StudentAnswerEmbeddedQueryObject on QueryBuilder<
    StudentAnswerEmbedded, StudentAnswerEmbedded, QFilterCondition> {}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

const QuestionEmbeddedSchema = Schema(
  name: r'QuestionEmbedded',
  id: -8336652783355181198,
  properties: {
    r'bodyMediaUuid': PropertySchema(
      id: 0,
      name: r'bodyMediaUuid',
      type: IsarType.string,
    ),
    r'bodyText': PropertySchema(
      id: 1,
      name: r'bodyText',
      type: IsarType.string,
    ),
    r'feedbackCorrect': PropertySchema(
      id: 2,
      name: r'feedbackCorrect',
      type: IsarType.string,
    ),
    r'feedbackIncorrect': PropertySchema(
      id: 3,
      name: r'feedbackIncorrect',
      type: IsarType.string,
    ),
    r'hotspotZones': PropertySchema(
      id: 4,
      name: r'hotspotZones',
      type: IsarType.objectList,
      target: r'HotspotZoneEmbedded',
    ),
    r'matchingDistractors': PropertySchema(
      id: 5,
      name: r'matchingDistractors',
      type: IsarType.objectList,
      target: r'MatchingDistractorEmbedded',
    ),
    r'matchingPairs': PropertySchema(
      id: 6,
      name: r'matchingPairs',
      type: IsarType.objectList,
      target: r'MatchingPairEmbedded',
    ),
    r'mcqOptions': PropertySchema(
      id: 7,
      name: r'mcqOptions',
      type: IsarType.objectList,
      target: r'McqOptionEmbedded',
    ),
    r'orderIndex': PropertySchema(
      id: 8,
      name: r'orderIndex',
      type: IsarType.long,
    ),
    r'points': PropertySchema(
      id: 9,
      name: r'points',
      type: IsarType.long,
    ),
    r'sequenceItems': PropertySchema(
      id: 10,
      name: r'sequenceItems',
      type: IsarType.objectList,
      target: r'SequenceItemEmbedded',
    ),
    r'shuffleOptions': PropertySchema(
      id: 11,
      name: r'shuffleOptions',
      type: IsarType.bool,
    ),
    r'timeLimitSeconds': PropertySchema(
      id: 12,
      name: r'timeLimitSeconds',
      type: IsarType.long,
    ),
    r'type': PropertySchema(
      id: 13,
      name: r'type',
      type: IsarType.string,
    ),
    r'uuid': PropertySchema(
      id: 14,
      name: r'uuid',
      type: IsarType.string,
    )
  },
  estimateSize: _questionEmbeddedEstimateSize,
  serialize: _questionEmbeddedSerialize,
  deserialize: _questionEmbeddedDeserialize,
  deserializeProp: _questionEmbeddedDeserializeProp,
);

int _questionEmbeddedEstimateSize(
  QuestionEmbedded object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.bodyMediaUuid;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.bodyText.length * 3;
  {
    final value = object.feedbackCorrect;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.feedbackIncorrect;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.hotspotZones.length * 3;
  {
    final offsets = allOffsets[HotspotZoneEmbedded]!;
    for (var i = 0; i < object.hotspotZones.length; i++) {
      final value = object.hotspotZones[i];
      bytesCount +=
          HotspotZoneEmbeddedSchema.estimateSize(value, offsets, allOffsets);
    }
  }
  bytesCount += 3 + object.matchingDistractors.length * 3;
  {
    final offsets = allOffsets[MatchingDistractorEmbedded]!;
    for (var i = 0; i < object.matchingDistractors.length; i++) {
      final value = object.matchingDistractors[i];
      bytesCount += MatchingDistractorEmbeddedSchema.estimateSize(
          value, offsets, allOffsets);
    }
  }
  bytesCount += 3 + object.matchingPairs.length * 3;
  {
    final offsets = allOffsets[MatchingPairEmbedded]!;
    for (var i = 0; i < object.matchingPairs.length; i++) {
      final value = object.matchingPairs[i];
      bytesCount +=
          MatchingPairEmbeddedSchema.estimateSize(value, offsets, allOffsets);
    }
  }
  bytesCount += 3 + object.mcqOptions.length * 3;
  {
    final offsets = allOffsets[McqOptionEmbedded]!;
    for (var i = 0; i < object.mcqOptions.length; i++) {
      final value = object.mcqOptions[i];
      bytesCount +=
          McqOptionEmbeddedSchema.estimateSize(value, offsets, allOffsets);
    }
  }
  bytesCount += 3 + object.sequenceItems.length * 3;
  {
    final offsets = allOffsets[SequenceItemEmbedded]!;
    for (var i = 0; i < object.sequenceItems.length; i++) {
      final value = object.sequenceItems[i];
      bytesCount +=
          SequenceItemEmbeddedSchema.estimateSize(value, offsets, allOffsets);
    }
  }
  bytesCount += 3 + object.type.length * 3;
  bytesCount += 3 + object.uuid.length * 3;
  return bytesCount;
}

void _questionEmbeddedSerialize(
  QuestionEmbedded object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.bodyMediaUuid);
  writer.writeString(offsets[1], object.bodyText);
  writer.writeString(offsets[2], object.feedbackCorrect);
  writer.writeString(offsets[3], object.feedbackIncorrect);
  writer.writeObjectList<HotspotZoneEmbedded>(
    offsets[4],
    allOffsets,
    HotspotZoneEmbeddedSchema.serialize,
    object.hotspotZones,
  );
  writer.writeObjectList<MatchingDistractorEmbedded>(
    offsets[5],
    allOffsets,
    MatchingDistractorEmbeddedSchema.serialize,
    object.matchingDistractors,
  );
  writer.writeObjectList<MatchingPairEmbedded>(
    offsets[6],
    allOffsets,
    MatchingPairEmbeddedSchema.serialize,
    object.matchingPairs,
  );
  writer.writeObjectList<McqOptionEmbedded>(
    offsets[7],
    allOffsets,
    McqOptionEmbeddedSchema.serialize,
    object.mcqOptions,
  );
  writer.writeLong(offsets[8], object.orderIndex);
  writer.writeLong(offsets[9], object.points);
  writer.writeObjectList<SequenceItemEmbedded>(
    offsets[10],
    allOffsets,
    SequenceItemEmbeddedSchema.serialize,
    object.sequenceItems,
  );
  writer.writeBool(offsets[11], object.shuffleOptions);
  writer.writeLong(offsets[12], object.timeLimitSeconds);
  writer.writeString(offsets[13], object.type);
  writer.writeString(offsets[14], object.uuid);
}

QuestionEmbedded _questionEmbeddedDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = QuestionEmbedded();
  object.bodyMediaUuid = reader.readStringOrNull(offsets[0]);
  object.bodyText = reader.readString(offsets[1]);
  object.feedbackCorrect = reader.readStringOrNull(offsets[2]);
  object.feedbackIncorrect = reader.readStringOrNull(offsets[3]);
  object.hotspotZones = reader.readObjectList<HotspotZoneEmbedded>(
        offsets[4],
        HotspotZoneEmbeddedSchema.deserialize,
        allOffsets,
        HotspotZoneEmbedded(),
      ) ??
      [];
  object.matchingDistractors =
      reader.readObjectList<MatchingDistractorEmbedded>(
            offsets[5],
            MatchingDistractorEmbeddedSchema.deserialize,
            allOffsets,
            MatchingDistractorEmbedded(),
          ) ??
          [];
  object.matchingPairs = reader.readObjectList<MatchingPairEmbedded>(
        offsets[6],
        MatchingPairEmbeddedSchema.deserialize,
        allOffsets,
        MatchingPairEmbedded(),
      ) ??
      [];
  object.mcqOptions = reader.readObjectList<McqOptionEmbedded>(
        offsets[7],
        McqOptionEmbeddedSchema.deserialize,
        allOffsets,
        McqOptionEmbedded(),
      ) ??
      [];
  object.orderIndex = reader.readLong(offsets[8]);
  object.points = reader.readLong(offsets[9]);
  object.sequenceItems = reader.readObjectList<SequenceItemEmbedded>(
        offsets[10],
        SequenceItemEmbeddedSchema.deserialize,
        allOffsets,
        SequenceItemEmbedded(),
      ) ??
      [];
  object.shuffleOptions = reader.readBool(offsets[11]);
  object.timeLimitSeconds = reader.readLongOrNull(offsets[12]);
  object.type = reader.readString(offsets[13]);
  object.uuid = reader.readString(offsets[14]);
  return object;
}

P _questionEmbeddedDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringOrNull(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readStringOrNull(offset)) as P;
    case 3:
      return (reader.readStringOrNull(offset)) as P;
    case 4:
      return (reader.readObjectList<HotspotZoneEmbedded>(
            offset,
            HotspotZoneEmbeddedSchema.deserialize,
            allOffsets,
            HotspotZoneEmbedded(),
          ) ??
          []) as P;
    case 5:
      return (reader.readObjectList<MatchingDistractorEmbedded>(
            offset,
            MatchingDistractorEmbeddedSchema.deserialize,
            allOffsets,
            MatchingDistractorEmbedded(),
          ) ??
          []) as P;
    case 6:
      return (reader.readObjectList<MatchingPairEmbedded>(
            offset,
            MatchingPairEmbeddedSchema.deserialize,
            allOffsets,
            MatchingPairEmbedded(),
          ) ??
          []) as P;
    case 7:
      return (reader.readObjectList<McqOptionEmbedded>(
            offset,
            McqOptionEmbeddedSchema.deserialize,
            allOffsets,
            McqOptionEmbedded(),
          ) ??
          []) as P;
    case 8:
      return (reader.readLong(offset)) as P;
    case 9:
      return (reader.readLong(offset)) as P;
    case 10:
      return (reader.readObjectList<SequenceItemEmbedded>(
            offset,
            SequenceItemEmbeddedSchema.deserialize,
            allOffsets,
            SequenceItemEmbedded(),
          ) ??
          []) as P;
    case 11:
      return (reader.readBool(offset)) as P;
    case 12:
      return (reader.readLongOrNull(offset)) as P;
    case 13:
      return (reader.readString(offset)) as P;
    case 14:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension QuestionEmbeddedQueryFilter
    on QueryBuilder<QuestionEmbedded, QuestionEmbedded, QFilterCondition> {
  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      bodyMediaUuidIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'bodyMediaUuid',
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      bodyMediaUuidIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'bodyMediaUuid',
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      bodyMediaUuidEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'bodyMediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      bodyMediaUuidGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'bodyMediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      bodyMediaUuidLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'bodyMediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      bodyMediaUuidBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'bodyMediaUuid',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      bodyMediaUuidStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'bodyMediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      bodyMediaUuidEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'bodyMediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      bodyMediaUuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'bodyMediaUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      bodyMediaUuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'bodyMediaUuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      bodyMediaUuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'bodyMediaUuid',
        value: '',
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      bodyMediaUuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'bodyMediaUuid',
        value: '',
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      bodyTextEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'bodyText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      bodyTextGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'bodyText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      bodyTextLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'bodyText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      bodyTextBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'bodyText',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      bodyTextStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'bodyText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      bodyTextEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'bodyText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      bodyTextContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'bodyText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      bodyTextMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'bodyText',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      bodyTextIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'bodyText',
        value: '',
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      bodyTextIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'bodyText',
        value: '',
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      feedbackCorrectIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'feedbackCorrect',
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      feedbackCorrectIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'feedbackCorrect',
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      feedbackCorrectEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'feedbackCorrect',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      feedbackCorrectGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'feedbackCorrect',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      feedbackCorrectLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'feedbackCorrect',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      feedbackCorrectBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'feedbackCorrect',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      feedbackCorrectStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'feedbackCorrect',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      feedbackCorrectEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'feedbackCorrect',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      feedbackCorrectContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'feedbackCorrect',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      feedbackCorrectMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'feedbackCorrect',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      feedbackCorrectIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'feedbackCorrect',
        value: '',
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      feedbackCorrectIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'feedbackCorrect',
        value: '',
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      feedbackIncorrectIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'feedbackIncorrect',
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      feedbackIncorrectIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'feedbackIncorrect',
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      feedbackIncorrectEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'feedbackIncorrect',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      feedbackIncorrectGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'feedbackIncorrect',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      feedbackIncorrectLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'feedbackIncorrect',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      feedbackIncorrectBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'feedbackIncorrect',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      feedbackIncorrectStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'feedbackIncorrect',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      feedbackIncorrectEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'feedbackIncorrect',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      feedbackIncorrectContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'feedbackIncorrect',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      feedbackIncorrectMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'feedbackIncorrect',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      feedbackIncorrectIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'feedbackIncorrect',
        value: '',
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      feedbackIncorrectIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'feedbackIncorrect',
        value: '',
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      hotspotZonesLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'hotspotZones',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      hotspotZonesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'hotspotZones',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      hotspotZonesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'hotspotZones',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      hotspotZonesLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'hotspotZones',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      hotspotZonesLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'hotspotZones',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      hotspotZonesLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'hotspotZones',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      matchingDistractorsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'matchingDistractors',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      matchingDistractorsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'matchingDistractors',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      matchingDistractorsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'matchingDistractors',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      matchingDistractorsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'matchingDistractors',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      matchingDistractorsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'matchingDistractors',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      matchingDistractorsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'matchingDistractors',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      matchingPairsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'matchingPairs',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      matchingPairsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'matchingPairs',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      matchingPairsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'matchingPairs',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      matchingPairsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'matchingPairs',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      matchingPairsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'matchingPairs',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      matchingPairsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'matchingPairs',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      mcqOptionsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mcqOptions',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      mcqOptionsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mcqOptions',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      mcqOptionsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mcqOptions',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      mcqOptionsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mcqOptions',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      mcqOptionsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mcqOptions',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      mcqOptionsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mcqOptions',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      orderIndexEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'orderIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      orderIndexGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'orderIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      orderIndexLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'orderIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      orderIndexBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'orderIndex',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      pointsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'points',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      pointsGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'points',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      pointsLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'points',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      pointsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'points',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      sequenceItemsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'sequenceItems',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      sequenceItemsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'sequenceItems',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      sequenceItemsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'sequenceItems',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      sequenceItemsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'sequenceItems',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      sequenceItemsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'sequenceItems',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      sequenceItemsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'sequenceItems',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      shuffleOptionsEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'shuffleOptions',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      timeLimitSecondsIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'timeLimitSeconds',
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      timeLimitSecondsIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'timeLimitSeconds',
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      timeLimitSecondsEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'timeLimitSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      timeLimitSecondsGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'timeLimitSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      timeLimitSecondsLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'timeLimitSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      timeLimitSecondsBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'timeLimitSeconds',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      typeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'type',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      typeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'type',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      typeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'type',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      typeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'type',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      typeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'type',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      typeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'type',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      typeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'type',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      typeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'type',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      typeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'type',
        value: '',
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      typeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'type',
        value: '',
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      uuidEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      uuidGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      uuidLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      uuidBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'uuid',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      uuidStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      uuidEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      uuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      uuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'uuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      uuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: '',
      ));
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      uuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'uuid',
        value: '',
      ));
    });
  }
}

extension QuestionEmbeddedQueryObject
    on QueryBuilder<QuestionEmbedded, QuestionEmbedded, QFilterCondition> {
  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      hotspotZonesElement(FilterQuery<HotspotZoneEmbedded> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'hotspotZones');
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      matchingDistractorsElement(FilterQuery<MatchingDistractorEmbedded> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'matchingDistractors');
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      matchingPairsElement(FilterQuery<MatchingPairEmbedded> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'matchingPairs');
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      mcqOptionsElement(FilterQuery<McqOptionEmbedded> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'mcqOptions');
    });
  }

  QueryBuilder<QuestionEmbedded, QuestionEmbedded, QAfterFilterCondition>
      sequenceItemsElement(FilterQuery<SequenceItemEmbedded> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'sequenceItems');
    });
  }
}
