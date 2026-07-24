// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'engine_risk_score.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$EngineRiskScore {
  /// Final risk score ranging from 0 (Safe) to 1000 (Critical Fraud)
  int get overallScore => throw _privateConstructorUsedError;

  /// Confidence interval of the prediction (0.0 to 1.0)
  double get confidenceScore => throw _privateConstructorUsedError;

  /// List of underlying risk factors contributing to the score
  List<RiskFactor> get contributingFactors =>
      throw _privateConstructorUsedError;

  /// Create a copy of EngineRiskScore
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EngineRiskScoreCopyWith<EngineRiskScore> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EngineRiskScoreCopyWith<$Res> {
  factory $EngineRiskScoreCopyWith(
          EngineRiskScore value, $Res Function(EngineRiskScore) then) =
      _$EngineRiskScoreCopyWithImpl<$Res, EngineRiskScore>;
  @useResult
  $Res call(
      {int overallScore,
      double confidenceScore,
      List<RiskFactor> contributingFactors});
}

/// @nodoc
class _$EngineRiskScoreCopyWithImpl<$Res, $Val extends EngineRiskScore>
    implements $EngineRiskScoreCopyWith<$Res> {
  _$EngineRiskScoreCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EngineRiskScore
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? overallScore = null,
    Object? confidenceScore = null,
    Object? contributingFactors = null,
  }) {
    return _then(_value.copyWith(
      overallScore: null == overallScore
          ? _value.overallScore
          : overallScore // ignore: cast_nullable_to_non_nullable
              as int,
      confidenceScore: null == confidenceScore
          ? _value.confidenceScore
          : confidenceScore // ignore: cast_nullable_to_non_nullable
              as double,
      contributingFactors: null == contributingFactors
          ? _value.contributingFactors
          : contributingFactors // ignore: cast_nullable_to_non_nullable
              as List<RiskFactor>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EngineRiskScoreImplCopyWith<$Res>
    implements $EngineRiskScoreCopyWith<$Res> {
  factory _$$EngineRiskScoreImplCopyWith(_$EngineRiskScoreImpl value,
          $Res Function(_$EngineRiskScoreImpl) then) =
      __$$EngineRiskScoreImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int overallScore,
      double confidenceScore,
      List<RiskFactor> contributingFactors});
}

/// @nodoc
class __$$EngineRiskScoreImplCopyWithImpl<$Res>
    extends _$EngineRiskScoreCopyWithImpl<$Res, _$EngineRiskScoreImpl>
    implements _$$EngineRiskScoreImplCopyWith<$Res> {
  __$$EngineRiskScoreImplCopyWithImpl(
      _$EngineRiskScoreImpl _value, $Res Function(_$EngineRiskScoreImpl) _then)
      : super(_value, _then);

  /// Create a copy of EngineRiskScore
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? overallScore = null,
    Object? confidenceScore = null,
    Object? contributingFactors = null,
  }) {
    return _then(_$EngineRiskScoreImpl(
      overallScore: null == overallScore
          ? _value.overallScore
          : overallScore // ignore: cast_nullable_to_non_nullable
              as int,
      confidenceScore: null == confidenceScore
          ? _value.confidenceScore
          : confidenceScore // ignore: cast_nullable_to_non_nullable
              as double,
      contributingFactors: null == contributingFactors
          ? _value._contributingFactors
          : contributingFactors // ignore: cast_nullable_to_non_nullable
              as List<RiskFactor>,
    ));
  }
}

/// @nodoc

class _$EngineRiskScoreImpl implements _EngineRiskScore {
  const _$EngineRiskScoreImpl(
      {required this.overallScore,
      required this.confidenceScore,
      final List<RiskFactor> contributingFactors = const []})
      : _contributingFactors = contributingFactors;

  /// Final risk score ranging from 0 (Safe) to 1000 (Critical Fraud)
  @override
  final int overallScore;

  /// Confidence interval of the prediction (0.0 to 1.0)
  @override
  final double confidenceScore;

  /// List of underlying risk factors contributing to the score
  final List<RiskFactor> _contributingFactors;

  /// List of underlying risk factors contributing to the score
  @override
  @JsonKey()
  List<RiskFactor> get contributingFactors {
    if (_contributingFactors is EqualUnmodifiableListView)
      return _contributingFactors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_contributingFactors);
  }

  @override
  String toString() {
    return 'EngineRiskScore(overallScore: $overallScore, confidenceScore: $confidenceScore, contributingFactors: $contributingFactors)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EngineRiskScoreImpl &&
            (identical(other.overallScore, overallScore) ||
                other.overallScore == overallScore) &&
            (identical(other.confidenceScore, confidenceScore) ||
                other.confidenceScore == confidenceScore) &&
            const DeepCollectionEquality()
                .equals(other._contributingFactors, _contributingFactors));
  }

  @override
  int get hashCode => Object.hash(runtimeType, overallScore, confidenceScore,
      const DeepCollectionEquality().hash(_contributingFactors));

  /// Create a copy of EngineRiskScore
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EngineRiskScoreImplCopyWith<_$EngineRiskScoreImpl> get copyWith =>
      __$$EngineRiskScoreImplCopyWithImpl<_$EngineRiskScoreImpl>(
          this, _$identity);
}

abstract class _EngineRiskScore implements EngineRiskScore {
  const factory _EngineRiskScore(
      {required final int overallScore,
      required final double confidenceScore,
      final List<RiskFactor> contributingFactors}) = _$EngineRiskScoreImpl;

  /// Final risk score ranging from 0 (Safe) to 1000 (Critical Fraud)
  @override
  int get overallScore;

  /// Confidence interval of the prediction (0.0 to 1.0)
  @override
  double get confidenceScore;

  /// List of underlying risk factors contributing to the score
  @override
  List<RiskFactor> get contributingFactors;

  /// Create a copy of EngineRiskScore
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EngineRiskScoreImplCopyWith<_$EngineRiskScoreImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
