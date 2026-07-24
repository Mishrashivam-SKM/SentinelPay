// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'analysis_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AnalysisSession _$AnalysisSessionFromJson(Map<String, dynamic> json) {
  return _AnalysisSession.fromJson(json);
}

/// @nodoc
mixin _$AnalysisSession {
  String get id => throw _privateConstructorUsedError;
  String get transactionId => throw _privateConstructorUsedError;
  String get riskAnalysisId => throw _privateConstructorUsedError;
  String get engineVersion => throw _privateConstructorUsedError;
  String get rulesetVersion => throw _privateConstructorUsedError;
  DateTime get startedAt => throw _privateConstructorUsedError;
  DateTime get completedAt => throw _privateConstructorUsedError;
  int get executionTimeMs => throw _privateConstructorUsedError;
  String get riskLevel => throw _privateConstructorUsedError;
  int get riskScore => throw _privateConstructorUsedError;
  double get confidenceScore => throw _privateConstructorUsedError;
  String? get userDecision => throw _privateConstructorUsedError;
  FeatureVector get featureVector => throw _privateConstructorUsedError;
  RiskAnalysisEntity get riskAnalysis => throw _privateConstructorUsedError;
  List<AnalysisTrace> get analysisTrace => throw _privateConstructorUsedError;
  Map<String, double> get confidenceBreakdown =>
      throw _privateConstructorUsedError;
  List<String> get intelligenceSources => throw _privateConstructorUsedError;
  Map<String, dynamic> get metadata => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this AnalysisSession to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AnalysisSession
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AnalysisSessionCopyWith<AnalysisSession> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnalysisSessionCopyWith<$Res> {
  factory $AnalysisSessionCopyWith(
          AnalysisSession value, $Res Function(AnalysisSession) then) =
      _$AnalysisSessionCopyWithImpl<$Res, AnalysisSession>;
  @useResult
  $Res call(
      {String id,
      String transactionId,
      String riskAnalysisId,
      String engineVersion,
      String rulesetVersion,
      DateTime startedAt,
      DateTime completedAt,
      int executionTimeMs,
      String riskLevel,
      int riskScore,
      double confidenceScore,
      String? userDecision,
      FeatureVector featureVector,
      RiskAnalysisEntity riskAnalysis,
      List<AnalysisTrace> analysisTrace,
      Map<String, double> confidenceBreakdown,
      List<String> intelligenceSources,
      Map<String, dynamic> metadata,
      DateTime createdAt});

  $FeatureVectorCopyWith<$Res> get featureVector;
}

/// @nodoc
class _$AnalysisSessionCopyWithImpl<$Res, $Val extends AnalysisSession>
    implements $AnalysisSessionCopyWith<$Res> {
  _$AnalysisSessionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AnalysisSession
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? transactionId = null,
    Object? riskAnalysisId = null,
    Object? engineVersion = null,
    Object? rulesetVersion = null,
    Object? startedAt = null,
    Object? completedAt = null,
    Object? executionTimeMs = null,
    Object? riskLevel = null,
    Object? riskScore = null,
    Object? confidenceScore = null,
    Object? userDecision = freezed,
    Object? featureVector = null,
    Object? riskAnalysis = null,
    Object? analysisTrace = null,
    Object? confidenceBreakdown = null,
    Object? intelligenceSources = null,
    Object? metadata = null,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      transactionId: null == transactionId
          ? _value.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as String,
      riskAnalysisId: null == riskAnalysisId
          ? _value.riskAnalysisId
          : riskAnalysisId // ignore: cast_nullable_to_non_nullable
              as String,
      engineVersion: null == engineVersion
          ? _value.engineVersion
          : engineVersion // ignore: cast_nullable_to_non_nullable
              as String,
      rulesetVersion: null == rulesetVersion
          ? _value.rulesetVersion
          : rulesetVersion // ignore: cast_nullable_to_non_nullable
              as String,
      startedAt: null == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      completedAt: null == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      executionTimeMs: null == executionTimeMs
          ? _value.executionTimeMs
          : executionTimeMs // ignore: cast_nullable_to_non_nullable
              as int,
      riskLevel: null == riskLevel
          ? _value.riskLevel
          : riskLevel // ignore: cast_nullable_to_non_nullable
              as String,
      riskScore: null == riskScore
          ? _value.riskScore
          : riskScore // ignore: cast_nullable_to_non_nullable
              as int,
      confidenceScore: null == confidenceScore
          ? _value.confidenceScore
          : confidenceScore // ignore: cast_nullable_to_non_nullable
              as double,
      userDecision: freezed == userDecision
          ? _value.userDecision
          : userDecision // ignore: cast_nullable_to_non_nullable
              as String?,
      featureVector: null == featureVector
          ? _value.featureVector
          : featureVector // ignore: cast_nullable_to_non_nullable
              as FeatureVector,
      riskAnalysis: null == riskAnalysis
          ? _value.riskAnalysis
          : riskAnalysis // ignore: cast_nullable_to_non_nullable
              as RiskAnalysisEntity,
      analysisTrace: null == analysisTrace
          ? _value.analysisTrace
          : analysisTrace // ignore: cast_nullable_to_non_nullable
              as List<AnalysisTrace>,
      confidenceBreakdown: null == confidenceBreakdown
          ? _value.confidenceBreakdown
          : confidenceBreakdown // ignore: cast_nullable_to_non_nullable
              as Map<String, double>,
      intelligenceSources: null == intelligenceSources
          ? _value.intelligenceSources
          : intelligenceSources // ignore: cast_nullable_to_non_nullable
              as List<String>,
      metadata: null == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }

  /// Create a copy of AnalysisSession
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FeatureVectorCopyWith<$Res> get featureVector {
    return $FeatureVectorCopyWith<$Res>(_value.featureVector, (value) {
      return _then(_value.copyWith(featureVector: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AnalysisSessionImplCopyWith<$Res>
    implements $AnalysisSessionCopyWith<$Res> {
  factory _$$AnalysisSessionImplCopyWith(_$AnalysisSessionImpl value,
          $Res Function(_$AnalysisSessionImpl) then) =
      __$$AnalysisSessionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String transactionId,
      String riskAnalysisId,
      String engineVersion,
      String rulesetVersion,
      DateTime startedAt,
      DateTime completedAt,
      int executionTimeMs,
      String riskLevel,
      int riskScore,
      double confidenceScore,
      String? userDecision,
      FeatureVector featureVector,
      RiskAnalysisEntity riskAnalysis,
      List<AnalysisTrace> analysisTrace,
      Map<String, double> confidenceBreakdown,
      List<String> intelligenceSources,
      Map<String, dynamic> metadata,
      DateTime createdAt});

  @override
  $FeatureVectorCopyWith<$Res> get featureVector;
}

/// @nodoc
class __$$AnalysisSessionImplCopyWithImpl<$Res>
    extends _$AnalysisSessionCopyWithImpl<$Res, _$AnalysisSessionImpl>
    implements _$$AnalysisSessionImplCopyWith<$Res> {
  __$$AnalysisSessionImplCopyWithImpl(
      _$AnalysisSessionImpl _value, $Res Function(_$AnalysisSessionImpl) _then)
      : super(_value, _then);

  /// Create a copy of AnalysisSession
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? transactionId = null,
    Object? riskAnalysisId = null,
    Object? engineVersion = null,
    Object? rulesetVersion = null,
    Object? startedAt = null,
    Object? completedAt = null,
    Object? executionTimeMs = null,
    Object? riskLevel = null,
    Object? riskScore = null,
    Object? confidenceScore = null,
    Object? userDecision = freezed,
    Object? featureVector = null,
    Object? riskAnalysis = null,
    Object? analysisTrace = null,
    Object? confidenceBreakdown = null,
    Object? intelligenceSources = null,
    Object? metadata = null,
    Object? createdAt = null,
  }) {
    return _then(_$AnalysisSessionImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      transactionId: null == transactionId
          ? _value.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as String,
      riskAnalysisId: null == riskAnalysisId
          ? _value.riskAnalysisId
          : riskAnalysisId // ignore: cast_nullable_to_non_nullable
              as String,
      engineVersion: null == engineVersion
          ? _value.engineVersion
          : engineVersion // ignore: cast_nullable_to_non_nullable
              as String,
      rulesetVersion: null == rulesetVersion
          ? _value.rulesetVersion
          : rulesetVersion // ignore: cast_nullable_to_non_nullable
              as String,
      startedAt: null == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      completedAt: null == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      executionTimeMs: null == executionTimeMs
          ? _value.executionTimeMs
          : executionTimeMs // ignore: cast_nullable_to_non_nullable
              as int,
      riskLevel: null == riskLevel
          ? _value.riskLevel
          : riskLevel // ignore: cast_nullable_to_non_nullable
              as String,
      riskScore: null == riskScore
          ? _value.riskScore
          : riskScore // ignore: cast_nullable_to_non_nullable
              as int,
      confidenceScore: null == confidenceScore
          ? _value.confidenceScore
          : confidenceScore // ignore: cast_nullable_to_non_nullable
              as double,
      userDecision: freezed == userDecision
          ? _value.userDecision
          : userDecision // ignore: cast_nullable_to_non_nullable
              as String?,
      featureVector: null == featureVector
          ? _value.featureVector
          : featureVector // ignore: cast_nullable_to_non_nullable
              as FeatureVector,
      riskAnalysis: null == riskAnalysis
          ? _value.riskAnalysis
          : riskAnalysis // ignore: cast_nullable_to_non_nullable
              as RiskAnalysisEntity,
      analysisTrace: null == analysisTrace
          ? _value._analysisTrace
          : analysisTrace // ignore: cast_nullable_to_non_nullable
              as List<AnalysisTrace>,
      confidenceBreakdown: null == confidenceBreakdown
          ? _value._confidenceBreakdown
          : confidenceBreakdown // ignore: cast_nullable_to_non_nullable
              as Map<String, double>,
      intelligenceSources: null == intelligenceSources
          ? _value._intelligenceSources
          : intelligenceSources // ignore: cast_nullable_to_non_nullable
              as List<String>,
      metadata: null == metadata
          ? _value._metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AnalysisSessionImpl implements _AnalysisSession {
  const _$AnalysisSessionImpl(
      {required this.id,
      required this.transactionId,
      required this.riskAnalysisId,
      required this.engineVersion,
      required this.rulesetVersion,
      required this.startedAt,
      required this.completedAt,
      required this.executionTimeMs,
      required this.riskLevel,
      required this.riskScore,
      required this.confidenceScore,
      this.userDecision,
      required this.featureVector,
      required this.riskAnalysis,
      required final List<AnalysisTrace> analysisTrace,
      required final Map<String, double> confidenceBreakdown,
      required final List<String> intelligenceSources,
      required final Map<String, dynamic> metadata,
      required this.createdAt})
      : _analysisTrace = analysisTrace,
        _confidenceBreakdown = confidenceBreakdown,
        _intelligenceSources = intelligenceSources,
        _metadata = metadata;

  factory _$AnalysisSessionImpl.fromJson(Map<String, dynamic> json) =>
      _$$AnalysisSessionImplFromJson(json);

  @override
  final String id;
  @override
  final String transactionId;
  @override
  final String riskAnalysisId;
  @override
  final String engineVersion;
  @override
  final String rulesetVersion;
  @override
  final DateTime startedAt;
  @override
  final DateTime completedAt;
  @override
  final int executionTimeMs;
  @override
  final String riskLevel;
  @override
  final int riskScore;
  @override
  final double confidenceScore;
  @override
  final String? userDecision;
  @override
  final FeatureVector featureVector;
  @override
  final RiskAnalysisEntity riskAnalysis;
  final List<AnalysisTrace> _analysisTrace;
  @override
  List<AnalysisTrace> get analysisTrace {
    if (_analysisTrace is EqualUnmodifiableListView) return _analysisTrace;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_analysisTrace);
  }

  final Map<String, double> _confidenceBreakdown;
  @override
  Map<String, double> get confidenceBreakdown {
    if (_confidenceBreakdown is EqualUnmodifiableMapView)
      return _confidenceBreakdown;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_confidenceBreakdown);
  }

  final List<String> _intelligenceSources;
  @override
  List<String> get intelligenceSources {
    if (_intelligenceSources is EqualUnmodifiableListView)
      return _intelligenceSources;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_intelligenceSources);
  }

  final Map<String, dynamic> _metadata;
  @override
  Map<String, dynamic> get metadata {
    if (_metadata is EqualUnmodifiableMapView) return _metadata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_metadata);
  }

  @override
  final DateTime createdAt;

  @override
  String toString() {
    return 'AnalysisSession(id: $id, transactionId: $transactionId, riskAnalysisId: $riskAnalysisId, engineVersion: $engineVersion, rulesetVersion: $rulesetVersion, startedAt: $startedAt, completedAt: $completedAt, executionTimeMs: $executionTimeMs, riskLevel: $riskLevel, riskScore: $riskScore, confidenceScore: $confidenceScore, userDecision: $userDecision, featureVector: $featureVector, riskAnalysis: $riskAnalysis, analysisTrace: $analysisTrace, confidenceBreakdown: $confidenceBreakdown, intelligenceSources: $intelligenceSources, metadata: $metadata, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnalysisSessionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.transactionId, transactionId) ||
                other.transactionId == transactionId) &&
            (identical(other.riskAnalysisId, riskAnalysisId) ||
                other.riskAnalysisId == riskAnalysisId) &&
            (identical(other.engineVersion, engineVersion) ||
                other.engineVersion == engineVersion) &&
            (identical(other.rulesetVersion, rulesetVersion) ||
                other.rulesetVersion == rulesetVersion) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.executionTimeMs, executionTimeMs) ||
                other.executionTimeMs == executionTimeMs) &&
            (identical(other.riskLevel, riskLevel) ||
                other.riskLevel == riskLevel) &&
            (identical(other.riskScore, riskScore) ||
                other.riskScore == riskScore) &&
            (identical(other.confidenceScore, confidenceScore) ||
                other.confidenceScore == confidenceScore) &&
            (identical(other.userDecision, userDecision) ||
                other.userDecision == userDecision) &&
            (identical(other.featureVector, featureVector) ||
                other.featureVector == featureVector) &&
            (identical(other.riskAnalysis, riskAnalysis) ||
                other.riskAnalysis == riskAnalysis) &&
            const DeepCollectionEquality()
                .equals(other._analysisTrace, _analysisTrace) &&
            const DeepCollectionEquality()
                .equals(other._confidenceBreakdown, _confidenceBreakdown) &&
            const DeepCollectionEquality()
                .equals(other._intelligenceSources, _intelligenceSources) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        transactionId,
        riskAnalysisId,
        engineVersion,
        rulesetVersion,
        startedAt,
        completedAt,
        executionTimeMs,
        riskLevel,
        riskScore,
        confidenceScore,
        userDecision,
        featureVector,
        riskAnalysis,
        const DeepCollectionEquality().hash(_analysisTrace),
        const DeepCollectionEquality().hash(_confidenceBreakdown),
        const DeepCollectionEquality().hash(_intelligenceSources),
        const DeepCollectionEquality().hash(_metadata),
        createdAt
      ]);

  /// Create a copy of AnalysisSession
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnalysisSessionImplCopyWith<_$AnalysisSessionImpl> get copyWith =>
      __$$AnalysisSessionImplCopyWithImpl<_$AnalysisSessionImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AnalysisSessionImplToJson(
      this,
    );
  }
}

abstract class _AnalysisSession implements AnalysisSession {
  const factory _AnalysisSession(
      {required final String id,
      required final String transactionId,
      required final String riskAnalysisId,
      required final String engineVersion,
      required final String rulesetVersion,
      required final DateTime startedAt,
      required final DateTime completedAt,
      required final int executionTimeMs,
      required final String riskLevel,
      required final int riskScore,
      required final double confidenceScore,
      final String? userDecision,
      required final FeatureVector featureVector,
      required final RiskAnalysisEntity riskAnalysis,
      required final List<AnalysisTrace> analysisTrace,
      required final Map<String, double> confidenceBreakdown,
      required final List<String> intelligenceSources,
      required final Map<String, dynamic> metadata,
      required final DateTime createdAt}) = _$AnalysisSessionImpl;

  factory _AnalysisSession.fromJson(Map<String, dynamic> json) =
      _$AnalysisSessionImpl.fromJson;

  @override
  String get id;
  @override
  String get transactionId;
  @override
  String get riskAnalysisId;
  @override
  String get engineVersion;
  @override
  String get rulesetVersion;
  @override
  DateTime get startedAt;
  @override
  DateTime get completedAt;
  @override
  int get executionTimeMs;
  @override
  String get riskLevel;
  @override
  int get riskScore;
  @override
  double get confidenceScore;
  @override
  String? get userDecision;
  @override
  FeatureVector get featureVector;
  @override
  RiskAnalysisEntity get riskAnalysis;
  @override
  List<AnalysisTrace> get analysisTrace;
  @override
  Map<String, double> get confidenceBreakdown;
  @override
  List<String> get intelligenceSources;
  @override
  Map<String, dynamic> get metadata;
  @override
  DateTime get createdAt;

  /// Create a copy of AnalysisSession
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnalysisSessionImplCopyWith<_$AnalysisSessionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
