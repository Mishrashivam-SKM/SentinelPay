// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'risk_analysis_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RiskFactorModel _$RiskFactorModelFromJson(Map<String, dynamic> json) {
  return _RiskFactorModel.fromJson(json);
}

/// @nodoc
mixin _$RiskFactorModel {
  String get description => throw _privateConstructorUsedError;
  int get contribution => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_critical')
  bool get isCritical => throw _privateConstructorUsedError;

  /// Serializes this RiskFactorModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RiskFactorModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RiskFactorModelCopyWith<RiskFactorModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RiskFactorModelCopyWith<$Res> {
  factory $RiskFactorModelCopyWith(
          RiskFactorModel value, $Res Function(RiskFactorModel) then) =
      _$RiskFactorModelCopyWithImpl<$Res, RiskFactorModel>;
  @useResult
  $Res call(
      {String description,
      int contribution,
      @JsonKey(name: 'is_critical') bool isCritical});
}

/// @nodoc
class _$RiskFactorModelCopyWithImpl<$Res, $Val extends RiskFactorModel>
    implements $RiskFactorModelCopyWith<$Res> {
  _$RiskFactorModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RiskFactorModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? description = null,
    Object? contribution = null,
    Object? isCritical = null,
  }) {
    return _then(_value.copyWith(
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      contribution: null == contribution
          ? _value.contribution
          : contribution // ignore: cast_nullable_to_non_nullable
              as int,
      isCritical: null == isCritical
          ? _value.isCritical
          : isCritical // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RiskFactorModelImplCopyWith<$Res>
    implements $RiskFactorModelCopyWith<$Res> {
  factory _$$RiskFactorModelImplCopyWith(_$RiskFactorModelImpl value,
          $Res Function(_$RiskFactorModelImpl) then) =
      __$$RiskFactorModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String description,
      int contribution,
      @JsonKey(name: 'is_critical') bool isCritical});
}

/// @nodoc
class __$$RiskFactorModelImplCopyWithImpl<$Res>
    extends _$RiskFactorModelCopyWithImpl<$Res, _$RiskFactorModelImpl>
    implements _$$RiskFactorModelImplCopyWith<$Res> {
  __$$RiskFactorModelImplCopyWithImpl(
      _$RiskFactorModelImpl _value, $Res Function(_$RiskFactorModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of RiskFactorModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? description = null,
    Object? contribution = null,
    Object? isCritical = null,
  }) {
    return _then(_$RiskFactorModelImpl(
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      contribution: null == contribution
          ? _value.contribution
          : contribution // ignore: cast_nullable_to_non_nullable
              as int,
      isCritical: null == isCritical
          ? _value.isCritical
          : isCritical // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RiskFactorModelImpl extends _RiskFactorModel {
  const _$RiskFactorModelImpl(
      {required this.description,
      required this.contribution,
      @JsonKey(name: 'is_critical') this.isCritical = false})
      : super._();

  factory _$RiskFactorModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RiskFactorModelImplFromJson(json);

  @override
  final String description;
  @override
  final int contribution;
  @override
  @JsonKey(name: 'is_critical')
  final bool isCritical;

  @override
  String toString() {
    return 'RiskFactorModel(description: $description, contribution: $contribution, isCritical: $isCritical)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RiskFactorModelImpl &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.contribution, contribution) ||
                other.contribution == contribution) &&
            (identical(other.isCritical, isCritical) ||
                other.isCritical == isCritical));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, description, contribution, isCritical);

  /// Create a copy of RiskFactorModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RiskFactorModelImplCopyWith<_$RiskFactorModelImpl> get copyWith =>
      __$$RiskFactorModelImplCopyWithImpl<_$RiskFactorModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RiskFactorModelImplToJson(
      this,
    );
  }
}

abstract class _RiskFactorModel extends RiskFactorModel {
  const factory _RiskFactorModel(
          {required final String description,
          required final int contribution,
          @JsonKey(name: 'is_critical') final bool isCritical}) =
      _$RiskFactorModelImpl;
  const _RiskFactorModel._() : super._();

  factory _RiskFactorModel.fromJson(Map<String, dynamic> json) =
      _$RiskFactorModelImpl.fromJson;

  @override
  String get description;
  @override
  int get contribution;
  @override
  @JsonKey(name: 'is_critical')
  bool get isCritical;

  /// Create a copy of RiskFactorModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RiskFactorModelImplCopyWith<_$RiskFactorModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RiskAnalysisModel _$RiskAnalysisModelFromJson(Map<String, dynamic> json) {
  return _RiskAnalysisModel.fromJson(json);
}

/// @nodoc
mixin _$RiskAnalysisModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'transaction_id')
  String get transactionId => throw _privateConstructorUsedError;
  @JsonKey(name: 'risk_score')
  int get riskScore => throw _privateConstructorUsedError;
  @JsonKey(name: 'risk_level')
  String get riskLevelStr => throw _privateConstructorUsedError;
  @JsonKey(name: 'engine_version')
  String get engineVersion => throw _privateConstructorUsedError;
  @JsonKey(name: 'factors_json')
  String get factorsJson => throw _privateConstructorUsedError;
  @JsonKey(name: 'explanation_json')
  String? get explanationJson => throw _privateConstructorUsedError;
  @JsonKey(name: 'traces_json')
  String get tracesJson => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_execution_time_ms')
  int get totalExecutionTimeMs => throw _privateConstructorUsedError;
  @JsonKey(name: 'confidence_score')
  double get confidenceScore => throw _privateConstructorUsedError;
  @JsonKey(name: 'confidence_reasoning')
  String get confidenceReasoning => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  int get createdAt => throw _privateConstructorUsedError;

  /// Serializes this RiskAnalysisModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RiskAnalysisModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RiskAnalysisModelCopyWith<RiskAnalysisModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RiskAnalysisModelCopyWith<$Res> {
  factory $RiskAnalysisModelCopyWith(
          RiskAnalysisModel value, $Res Function(RiskAnalysisModel) then) =
      _$RiskAnalysisModelCopyWithImpl<$Res, RiskAnalysisModel>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'transaction_id') String transactionId,
      @JsonKey(name: 'risk_score') int riskScore,
      @JsonKey(name: 'risk_level') String riskLevelStr,
      @JsonKey(name: 'engine_version') String engineVersion,
      @JsonKey(name: 'factors_json') String factorsJson,
      @JsonKey(name: 'explanation_json') String? explanationJson,
      @JsonKey(name: 'traces_json') String tracesJson,
      @JsonKey(name: 'total_execution_time_ms') int totalExecutionTimeMs,
      @JsonKey(name: 'confidence_score') double confidenceScore,
      @JsonKey(name: 'confidence_reasoning') String confidenceReasoning,
      @JsonKey(name: 'created_at') int createdAt});
}

/// @nodoc
class _$RiskAnalysisModelCopyWithImpl<$Res, $Val extends RiskAnalysisModel>
    implements $RiskAnalysisModelCopyWith<$Res> {
  _$RiskAnalysisModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RiskAnalysisModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? transactionId = null,
    Object? riskScore = null,
    Object? riskLevelStr = null,
    Object? engineVersion = null,
    Object? factorsJson = null,
    Object? explanationJson = freezed,
    Object? tracesJson = null,
    Object? totalExecutionTimeMs = null,
    Object? confidenceScore = null,
    Object? confidenceReasoning = null,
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
      riskScore: null == riskScore
          ? _value.riskScore
          : riskScore // ignore: cast_nullable_to_non_nullable
              as int,
      riskLevelStr: null == riskLevelStr
          ? _value.riskLevelStr
          : riskLevelStr // ignore: cast_nullable_to_non_nullable
              as String,
      engineVersion: null == engineVersion
          ? _value.engineVersion
          : engineVersion // ignore: cast_nullable_to_non_nullable
              as String,
      factorsJson: null == factorsJson
          ? _value.factorsJson
          : factorsJson // ignore: cast_nullable_to_non_nullable
              as String,
      explanationJson: freezed == explanationJson
          ? _value.explanationJson
          : explanationJson // ignore: cast_nullable_to_non_nullable
              as String?,
      tracesJson: null == tracesJson
          ? _value.tracesJson
          : tracesJson // ignore: cast_nullable_to_non_nullable
              as String,
      totalExecutionTimeMs: null == totalExecutionTimeMs
          ? _value.totalExecutionTimeMs
          : totalExecutionTimeMs // ignore: cast_nullable_to_non_nullable
              as int,
      confidenceScore: null == confidenceScore
          ? _value.confidenceScore
          : confidenceScore // ignore: cast_nullable_to_non_nullable
              as double,
      confidenceReasoning: null == confidenceReasoning
          ? _value.confidenceReasoning
          : confidenceReasoning // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RiskAnalysisModelImplCopyWith<$Res>
    implements $RiskAnalysisModelCopyWith<$Res> {
  factory _$$RiskAnalysisModelImplCopyWith(_$RiskAnalysisModelImpl value,
          $Res Function(_$RiskAnalysisModelImpl) then) =
      __$$RiskAnalysisModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'transaction_id') String transactionId,
      @JsonKey(name: 'risk_score') int riskScore,
      @JsonKey(name: 'risk_level') String riskLevelStr,
      @JsonKey(name: 'engine_version') String engineVersion,
      @JsonKey(name: 'factors_json') String factorsJson,
      @JsonKey(name: 'explanation_json') String? explanationJson,
      @JsonKey(name: 'traces_json') String tracesJson,
      @JsonKey(name: 'total_execution_time_ms') int totalExecutionTimeMs,
      @JsonKey(name: 'confidence_score') double confidenceScore,
      @JsonKey(name: 'confidence_reasoning') String confidenceReasoning,
      @JsonKey(name: 'created_at') int createdAt});
}

/// @nodoc
class __$$RiskAnalysisModelImplCopyWithImpl<$Res>
    extends _$RiskAnalysisModelCopyWithImpl<$Res, _$RiskAnalysisModelImpl>
    implements _$$RiskAnalysisModelImplCopyWith<$Res> {
  __$$RiskAnalysisModelImplCopyWithImpl(_$RiskAnalysisModelImpl _value,
      $Res Function(_$RiskAnalysisModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of RiskAnalysisModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? transactionId = null,
    Object? riskScore = null,
    Object? riskLevelStr = null,
    Object? engineVersion = null,
    Object? factorsJson = null,
    Object? explanationJson = freezed,
    Object? tracesJson = null,
    Object? totalExecutionTimeMs = null,
    Object? confidenceScore = null,
    Object? confidenceReasoning = null,
    Object? createdAt = null,
  }) {
    return _then(_$RiskAnalysisModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      transactionId: null == transactionId
          ? _value.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as String,
      riskScore: null == riskScore
          ? _value.riskScore
          : riskScore // ignore: cast_nullable_to_non_nullable
              as int,
      riskLevelStr: null == riskLevelStr
          ? _value.riskLevelStr
          : riskLevelStr // ignore: cast_nullable_to_non_nullable
              as String,
      engineVersion: null == engineVersion
          ? _value.engineVersion
          : engineVersion // ignore: cast_nullable_to_non_nullable
              as String,
      factorsJson: null == factorsJson
          ? _value.factorsJson
          : factorsJson // ignore: cast_nullable_to_non_nullable
              as String,
      explanationJson: freezed == explanationJson
          ? _value.explanationJson
          : explanationJson // ignore: cast_nullable_to_non_nullable
              as String?,
      tracesJson: null == tracesJson
          ? _value.tracesJson
          : tracesJson // ignore: cast_nullable_to_non_nullable
              as String,
      totalExecutionTimeMs: null == totalExecutionTimeMs
          ? _value.totalExecutionTimeMs
          : totalExecutionTimeMs // ignore: cast_nullable_to_non_nullable
              as int,
      confidenceScore: null == confidenceScore
          ? _value.confidenceScore
          : confidenceScore // ignore: cast_nullable_to_non_nullable
              as double,
      confidenceReasoning: null == confidenceReasoning
          ? _value.confidenceReasoning
          : confidenceReasoning // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RiskAnalysisModelImpl extends _RiskAnalysisModel {
  const _$RiskAnalysisModelImpl(
      {required this.id,
      @JsonKey(name: 'transaction_id') required this.transactionId,
      @JsonKey(name: 'risk_score') required this.riskScore,
      @JsonKey(name: 'risk_level') required this.riskLevelStr,
      @JsonKey(name: 'engine_version') required this.engineVersion,
      @JsonKey(name: 'factors_json') required this.factorsJson,
      @JsonKey(name: 'explanation_json') this.explanationJson,
      @JsonKey(name: 'traces_json') this.tracesJson = '[]',
      @JsonKey(name: 'total_execution_time_ms') this.totalExecutionTimeMs = 0,
      @JsonKey(name: 'confidence_score') this.confidenceScore = 1.0,
      @JsonKey(name: 'confidence_reasoning') this.confidenceReasoning = '',
      @JsonKey(name: 'created_at') required this.createdAt})
      : super._();

  factory _$RiskAnalysisModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RiskAnalysisModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'transaction_id')
  final String transactionId;
  @override
  @JsonKey(name: 'risk_score')
  final int riskScore;
  @override
  @JsonKey(name: 'risk_level')
  final String riskLevelStr;
  @override
  @JsonKey(name: 'engine_version')
  final String engineVersion;
  @override
  @JsonKey(name: 'factors_json')
  final String factorsJson;
  @override
  @JsonKey(name: 'explanation_json')
  final String? explanationJson;
  @override
  @JsonKey(name: 'traces_json')
  final String tracesJson;
  @override
  @JsonKey(name: 'total_execution_time_ms')
  final int totalExecutionTimeMs;
  @override
  @JsonKey(name: 'confidence_score')
  final double confidenceScore;
  @override
  @JsonKey(name: 'confidence_reasoning')
  final String confidenceReasoning;
  @override
  @JsonKey(name: 'created_at')
  final int createdAt;

  @override
  String toString() {
    return 'RiskAnalysisModel(id: $id, transactionId: $transactionId, riskScore: $riskScore, riskLevelStr: $riskLevelStr, engineVersion: $engineVersion, factorsJson: $factorsJson, explanationJson: $explanationJson, tracesJson: $tracesJson, totalExecutionTimeMs: $totalExecutionTimeMs, confidenceScore: $confidenceScore, confidenceReasoning: $confidenceReasoning, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RiskAnalysisModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.transactionId, transactionId) ||
                other.transactionId == transactionId) &&
            (identical(other.riskScore, riskScore) ||
                other.riskScore == riskScore) &&
            (identical(other.riskLevelStr, riskLevelStr) ||
                other.riskLevelStr == riskLevelStr) &&
            (identical(other.engineVersion, engineVersion) ||
                other.engineVersion == engineVersion) &&
            (identical(other.factorsJson, factorsJson) ||
                other.factorsJson == factorsJson) &&
            (identical(other.explanationJson, explanationJson) ||
                other.explanationJson == explanationJson) &&
            (identical(other.tracesJson, tracesJson) ||
                other.tracesJson == tracesJson) &&
            (identical(other.totalExecutionTimeMs, totalExecutionTimeMs) ||
                other.totalExecutionTimeMs == totalExecutionTimeMs) &&
            (identical(other.confidenceScore, confidenceScore) ||
                other.confidenceScore == confidenceScore) &&
            (identical(other.confidenceReasoning, confidenceReasoning) ||
                other.confidenceReasoning == confidenceReasoning) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      transactionId,
      riskScore,
      riskLevelStr,
      engineVersion,
      factorsJson,
      explanationJson,
      tracesJson,
      totalExecutionTimeMs,
      confidenceScore,
      confidenceReasoning,
      createdAt);

  /// Create a copy of RiskAnalysisModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RiskAnalysisModelImplCopyWith<_$RiskAnalysisModelImpl> get copyWith =>
      __$$RiskAnalysisModelImplCopyWithImpl<_$RiskAnalysisModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RiskAnalysisModelImplToJson(
      this,
    );
  }
}

abstract class _RiskAnalysisModel extends RiskAnalysisModel {
  const factory _RiskAnalysisModel(
      {required final String id,
      @JsonKey(name: 'transaction_id') required final String transactionId,
      @JsonKey(name: 'risk_score') required final int riskScore,
      @JsonKey(name: 'risk_level') required final String riskLevelStr,
      @JsonKey(name: 'engine_version') required final String engineVersion,
      @JsonKey(name: 'factors_json') required final String factorsJson,
      @JsonKey(name: 'explanation_json') final String? explanationJson,
      @JsonKey(name: 'traces_json') final String tracesJson,
      @JsonKey(name: 'total_execution_time_ms') final int totalExecutionTimeMs,
      @JsonKey(name: 'confidence_score') final double confidenceScore,
      @JsonKey(name: 'confidence_reasoning') final String confidenceReasoning,
      @JsonKey(name: 'created_at')
      required final int createdAt}) = _$RiskAnalysisModelImpl;
  const _RiskAnalysisModel._() : super._();

  factory _RiskAnalysisModel.fromJson(Map<String, dynamic> json) =
      _$RiskAnalysisModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'transaction_id')
  String get transactionId;
  @override
  @JsonKey(name: 'risk_score')
  int get riskScore;
  @override
  @JsonKey(name: 'risk_level')
  String get riskLevelStr;
  @override
  @JsonKey(name: 'engine_version')
  String get engineVersion;
  @override
  @JsonKey(name: 'factors_json')
  String get factorsJson;
  @override
  @JsonKey(name: 'explanation_json')
  String? get explanationJson;
  @override
  @JsonKey(name: 'traces_json')
  String get tracesJson;
  @override
  @JsonKey(name: 'total_execution_time_ms')
  int get totalExecutionTimeMs;
  @override
  @JsonKey(name: 'confidence_score')
  double get confidenceScore;
  @override
  @JsonKey(name: 'confidence_reasoning')
  String get confidenceReasoning;
  @override
  @JsonKey(name: 'created_at')
  int get createdAt;

  /// Create a copy of RiskAnalysisModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RiskAnalysisModelImplCopyWith<_$RiskAnalysisModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
