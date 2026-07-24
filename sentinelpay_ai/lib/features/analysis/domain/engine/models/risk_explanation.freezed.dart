// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'risk_explanation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RiskExplanation _$RiskExplanationFromJson(Map<String, dynamic> json) {
  return _RiskExplanation.fromJson(json);
}

/// @nodoc
mixin _$RiskExplanation {
  /// A single sentence executive summary of the risk
  String get executiveSummary => throw _privateConstructorUsedError;

  /// The top three factors driving the analysis (human readable)
  List<String> get topFactors => throw _privateConstructorUsedError;

  /// A paragraph explaining the reasoning behind the score in detail
  String get detailedReasoning => throw _privateConstructorUsedError;

  /// Suggested next steps for the user
  List<String> get actionableRecommendations =>
      throw _privateConstructorUsedError;

  /// Serializes this RiskExplanation to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RiskExplanation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RiskExplanationCopyWith<RiskExplanation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RiskExplanationCopyWith<$Res> {
  factory $RiskExplanationCopyWith(
          RiskExplanation value, $Res Function(RiskExplanation) then) =
      _$RiskExplanationCopyWithImpl<$Res, RiskExplanation>;
  @useResult
  $Res call(
      {String executiveSummary,
      List<String> topFactors,
      String detailedReasoning,
      List<String> actionableRecommendations});
}

/// @nodoc
class _$RiskExplanationCopyWithImpl<$Res, $Val extends RiskExplanation>
    implements $RiskExplanationCopyWith<$Res> {
  _$RiskExplanationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RiskExplanation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? executiveSummary = null,
    Object? topFactors = null,
    Object? detailedReasoning = null,
    Object? actionableRecommendations = null,
  }) {
    return _then(_value.copyWith(
      executiveSummary: null == executiveSummary
          ? _value.executiveSummary
          : executiveSummary // ignore: cast_nullable_to_non_nullable
              as String,
      topFactors: null == topFactors
          ? _value.topFactors
          : topFactors // ignore: cast_nullable_to_non_nullable
              as List<String>,
      detailedReasoning: null == detailedReasoning
          ? _value.detailedReasoning
          : detailedReasoning // ignore: cast_nullable_to_non_nullable
              as String,
      actionableRecommendations: null == actionableRecommendations
          ? _value.actionableRecommendations
          : actionableRecommendations // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RiskExplanationImplCopyWith<$Res>
    implements $RiskExplanationCopyWith<$Res> {
  factory _$$RiskExplanationImplCopyWith(_$RiskExplanationImpl value,
          $Res Function(_$RiskExplanationImpl) then) =
      __$$RiskExplanationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String executiveSummary,
      List<String> topFactors,
      String detailedReasoning,
      List<String> actionableRecommendations});
}

/// @nodoc
class __$$RiskExplanationImplCopyWithImpl<$Res>
    extends _$RiskExplanationCopyWithImpl<$Res, _$RiskExplanationImpl>
    implements _$$RiskExplanationImplCopyWith<$Res> {
  __$$RiskExplanationImplCopyWithImpl(
      _$RiskExplanationImpl _value, $Res Function(_$RiskExplanationImpl) _then)
      : super(_value, _then);

  /// Create a copy of RiskExplanation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? executiveSummary = null,
    Object? topFactors = null,
    Object? detailedReasoning = null,
    Object? actionableRecommendations = null,
  }) {
    return _then(_$RiskExplanationImpl(
      executiveSummary: null == executiveSummary
          ? _value.executiveSummary
          : executiveSummary // ignore: cast_nullable_to_non_nullable
              as String,
      topFactors: null == topFactors
          ? _value._topFactors
          : topFactors // ignore: cast_nullable_to_non_nullable
              as List<String>,
      detailedReasoning: null == detailedReasoning
          ? _value.detailedReasoning
          : detailedReasoning // ignore: cast_nullable_to_non_nullable
              as String,
      actionableRecommendations: null == actionableRecommendations
          ? _value._actionableRecommendations
          : actionableRecommendations // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RiskExplanationImpl implements _RiskExplanation {
  const _$RiskExplanationImpl(
      {required this.executiveSummary,
      final List<String> topFactors = const [],
      required this.detailedReasoning,
      final List<String> actionableRecommendations = const []})
      : _topFactors = topFactors,
        _actionableRecommendations = actionableRecommendations;

  factory _$RiskExplanationImpl.fromJson(Map<String, dynamic> json) =>
      _$$RiskExplanationImplFromJson(json);

  /// A single sentence executive summary of the risk
  @override
  final String executiveSummary;

  /// The top three factors driving the analysis (human readable)
  final List<String> _topFactors;

  /// The top three factors driving the analysis (human readable)
  @override
  @JsonKey()
  List<String> get topFactors {
    if (_topFactors is EqualUnmodifiableListView) return _topFactors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_topFactors);
  }

  /// A paragraph explaining the reasoning behind the score in detail
  @override
  final String detailedReasoning;

  /// Suggested next steps for the user
  final List<String> _actionableRecommendations;

  /// Suggested next steps for the user
  @override
  @JsonKey()
  List<String> get actionableRecommendations {
    if (_actionableRecommendations is EqualUnmodifiableListView)
      return _actionableRecommendations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_actionableRecommendations);
  }

  @override
  String toString() {
    return 'RiskExplanation(executiveSummary: $executiveSummary, topFactors: $topFactors, detailedReasoning: $detailedReasoning, actionableRecommendations: $actionableRecommendations)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RiskExplanationImpl &&
            (identical(other.executiveSummary, executiveSummary) ||
                other.executiveSummary == executiveSummary) &&
            const DeepCollectionEquality()
                .equals(other._topFactors, _topFactors) &&
            (identical(other.detailedReasoning, detailedReasoning) ||
                other.detailedReasoning == detailedReasoning) &&
            const DeepCollectionEquality().equals(
                other._actionableRecommendations, _actionableRecommendations));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      executiveSummary,
      const DeepCollectionEquality().hash(_topFactors),
      detailedReasoning,
      const DeepCollectionEquality().hash(_actionableRecommendations));

  /// Create a copy of RiskExplanation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RiskExplanationImplCopyWith<_$RiskExplanationImpl> get copyWith =>
      __$$RiskExplanationImplCopyWithImpl<_$RiskExplanationImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RiskExplanationImplToJson(
      this,
    );
  }
}

abstract class _RiskExplanation implements RiskExplanation {
  const factory _RiskExplanation(
      {required final String executiveSummary,
      final List<String> topFactors,
      required final String detailedReasoning,
      final List<String> actionableRecommendations}) = _$RiskExplanationImpl;

  factory _RiskExplanation.fromJson(Map<String, dynamic> json) =
      _$RiskExplanationImpl.fromJson;

  /// A single sentence executive summary of the risk
  @override
  String get executiveSummary;

  /// The top three factors driving the analysis (human readable)
  @override
  List<String> get topFactors;

  /// A paragraph explaining the reasoning behind the score in detail
  @override
  String get detailedReasoning;

  /// Suggested next steps for the user
  @override
  List<String> get actionableRecommendations;

  /// Create a copy of RiskExplanation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RiskExplanationImplCopyWith<_$RiskExplanationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
