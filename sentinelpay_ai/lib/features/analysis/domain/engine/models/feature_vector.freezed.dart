// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feature_vector.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

FeatureVector _$FeatureVectorFromJson(Map<String, dynamic> json) {
  return _FeatureVector.fromJson(json);
}

/// @nodoc
mixin _$FeatureVector {
  /// Standardized Z-score of the transaction amount compared to user history. Null if insufficient history.
  double? get amountZScore => throw _privateConstructorUsedError;

  /// Percentile of this transaction amount against user history. Null if insufficient history.
  double? get amountPercentile => throw _privateConstructorUsedError;

  /// Number of transactions within the last 60 minutes
  int get velocity1Hour => throw _privateConstructorUsedError;

  /// Number of transactions within the last 24 hours
  int get velocity24Hours => throw _privateConstructorUsedError;

  /// True if the transaction occurs between 1 AM and 5 AM local time
  bool get isUnusualTimeOfDay => throw _privateConstructorUsedError;

  /// Community reported complaints against this VPA/Merchant
  int get communityFlags => throw _privateConstructorUsedError;

  /// How old the beneficiary account/VPA is (in days)
  int get beneficiaryAgeDays => throw _privateConstructorUsedError;

  /// Whether this is a new device or IP address
  bool get isNewDevice => throw _privateConstructorUsedError;

  /// Trust score of the current device environment (0.0 to 1.0)
  double get deviceTrustScore => throw _privateConstructorUsedError;

  /// Whether there was sufficient historical data to compute rolling averages
  bool get hasSufficientHistory => throw _privateConstructorUsedError;

  /// Whether community intelligence data was successfully retrieved
  bool get hasCommunityData => throw _privateConstructorUsedError;

  /// Timestamps of community reports for this beneficiary to calculate time-decay
  List<DateTime> get communityReportDates => throw _privateConstructorUsedError;

  /// Serializes this FeatureVector to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FeatureVector
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FeatureVectorCopyWith<FeatureVector> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FeatureVectorCopyWith<$Res> {
  factory $FeatureVectorCopyWith(
          FeatureVector value, $Res Function(FeatureVector) then) =
      _$FeatureVectorCopyWithImpl<$Res, FeatureVector>;
  @useResult
  $Res call(
      {double? amountZScore,
      double? amountPercentile,
      int velocity1Hour,
      int velocity24Hours,
      bool isUnusualTimeOfDay,
      int communityFlags,
      int beneficiaryAgeDays,
      bool isNewDevice,
      double deviceTrustScore,
      bool hasSufficientHistory,
      bool hasCommunityData,
      List<DateTime> communityReportDates});
}

/// @nodoc
class _$FeatureVectorCopyWithImpl<$Res, $Val extends FeatureVector>
    implements $FeatureVectorCopyWith<$Res> {
  _$FeatureVectorCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FeatureVector
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amountZScore = freezed,
    Object? amountPercentile = freezed,
    Object? velocity1Hour = null,
    Object? velocity24Hours = null,
    Object? isUnusualTimeOfDay = null,
    Object? communityFlags = null,
    Object? beneficiaryAgeDays = null,
    Object? isNewDevice = null,
    Object? deviceTrustScore = null,
    Object? hasSufficientHistory = null,
    Object? hasCommunityData = null,
    Object? communityReportDates = null,
  }) {
    return _then(_value.copyWith(
      amountZScore: freezed == amountZScore
          ? _value.amountZScore
          : amountZScore // ignore: cast_nullable_to_non_nullable
              as double?,
      amountPercentile: freezed == amountPercentile
          ? _value.amountPercentile
          : amountPercentile // ignore: cast_nullable_to_non_nullable
              as double?,
      velocity1Hour: null == velocity1Hour
          ? _value.velocity1Hour
          : velocity1Hour // ignore: cast_nullable_to_non_nullable
              as int,
      velocity24Hours: null == velocity24Hours
          ? _value.velocity24Hours
          : velocity24Hours // ignore: cast_nullable_to_non_nullable
              as int,
      isUnusualTimeOfDay: null == isUnusualTimeOfDay
          ? _value.isUnusualTimeOfDay
          : isUnusualTimeOfDay // ignore: cast_nullable_to_non_nullable
              as bool,
      communityFlags: null == communityFlags
          ? _value.communityFlags
          : communityFlags // ignore: cast_nullable_to_non_nullable
              as int,
      beneficiaryAgeDays: null == beneficiaryAgeDays
          ? _value.beneficiaryAgeDays
          : beneficiaryAgeDays // ignore: cast_nullable_to_non_nullable
              as int,
      isNewDevice: null == isNewDevice
          ? _value.isNewDevice
          : isNewDevice // ignore: cast_nullable_to_non_nullable
              as bool,
      deviceTrustScore: null == deviceTrustScore
          ? _value.deviceTrustScore
          : deviceTrustScore // ignore: cast_nullable_to_non_nullable
              as double,
      hasSufficientHistory: null == hasSufficientHistory
          ? _value.hasSufficientHistory
          : hasSufficientHistory // ignore: cast_nullable_to_non_nullable
              as bool,
      hasCommunityData: null == hasCommunityData
          ? _value.hasCommunityData
          : hasCommunityData // ignore: cast_nullable_to_non_nullable
              as bool,
      communityReportDates: null == communityReportDates
          ? _value.communityReportDates
          : communityReportDates // ignore: cast_nullable_to_non_nullable
              as List<DateTime>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FeatureVectorImplCopyWith<$Res>
    implements $FeatureVectorCopyWith<$Res> {
  factory _$$FeatureVectorImplCopyWith(
          _$FeatureVectorImpl value, $Res Function(_$FeatureVectorImpl) then) =
      __$$FeatureVectorImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double? amountZScore,
      double? amountPercentile,
      int velocity1Hour,
      int velocity24Hours,
      bool isUnusualTimeOfDay,
      int communityFlags,
      int beneficiaryAgeDays,
      bool isNewDevice,
      double deviceTrustScore,
      bool hasSufficientHistory,
      bool hasCommunityData,
      List<DateTime> communityReportDates});
}

/// @nodoc
class __$$FeatureVectorImplCopyWithImpl<$Res>
    extends _$FeatureVectorCopyWithImpl<$Res, _$FeatureVectorImpl>
    implements _$$FeatureVectorImplCopyWith<$Res> {
  __$$FeatureVectorImplCopyWithImpl(
      _$FeatureVectorImpl _value, $Res Function(_$FeatureVectorImpl) _then)
      : super(_value, _then);

  /// Create a copy of FeatureVector
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amountZScore = freezed,
    Object? amountPercentile = freezed,
    Object? velocity1Hour = null,
    Object? velocity24Hours = null,
    Object? isUnusualTimeOfDay = null,
    Object? communityFlags = null,
    Object? beneficiaryAgeDays = null,
    Object? isNewDevice = null,
    Object? deviceTrustScore = null,
    Object? hasSufficientHistory = null,
    Object? hasCommunityData = null,
    Object? communityReportDates = null,
  }) {
    return _then(_$FeatureVectorImpl(
      amountZScore: freezed == amountZScore
          ? _value.amountZScore
          : amountZScore // ignore: cast_nullable_to_non_nullable
              as double?,
      amountPercentile: freezed == amountPercentile
          ? _value.amountPercentile
          : amountPercentile // ignore: cast_nullable_to_non_nullable
              as double?,
      velocity1Hour: null == velocity1Hour
          ? _value.velocity1Hour
          : velocity1Hour // ignore: cast_nullable_to_non_nullable
              as int,
      velocity24Hours: null == velocity24Hours
          ? _value.velocity24Hours
          : velocity24Hours // ignore: cast_nullable_to_non_nullable
              as int,
      isUnusualTimeOfDay: null == isUnusualTimeOfDay
          ? _value.isUnusualTimeOfDay
          : isUnusualTimeOfDay // ignore: cast_nullable_to_non_nullable
              as bool,
      communityFlags: null == communityFlags
          ? _value.communityFlags
          : communityFlags // ignore: cast_nullable_to_non_nullable
              as int,
      beneficiaryAgeDays: null == beneficiaryAgeDays
          ? _value.beneficiaryAgeDays
          : beneficiaryAgeDays // ignore: cast_nullable_to_non_nullable
              as int,
      isNewDevice: null == isNewDevice
          ? _value.isNewDevice
          : isNewDevice // ignore: cast_nullable_to_non_nullable
              as bool,
      deviceTrustScore: null == deviceTrustScore
          ? _value.deviceTrustScore
          : deviceTrustScore // ignore: cast_nullable_to_non_nullable
              as double,
      hasSufficientHistory: null == hasSufficientHistory
          ? _value.hasSufficientHistory
          : hasSufficientHistory // ignore: cast_nullable_to_non_nullable
              as bool,
      hasCommunityData: null == hasCommunityData
          ? _value.hasCommunityData
          : hasCommunityData // ignore: cast_nullable_to_non_nullable
              as bool,
      communityReportDates: null == communityReportDates
          ? _value._communityReportDates
          : communityReportDates // ignore: cast_nullable_to_non_nullable
              as List<DateTime>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FeatureVectorImpl implements _FeatureVector {
  const _$FeatureVectorImpl(
      {this.amountZScore,
      this.amountPercentile,
      this.velocity1Hour = 0,
      this.velocity24Hours = 0,
      this.isUnusualTimeOfDay = false,
      this.communityFlags = 0,
      this.beneficiaryAgeDays = 365,
      this.isNewDevice = false,
      this.deviceTrustScore = 1.0,
      this.hasSufficientHistory = false,
      this.hasCommunityData = false,
      final List<DateTime> communityReportDates = const []})
      : _communityReportDates = communityReportDates;

  factory _$FeatureVectorImpl.fromJson(Map<String, dynamic> json) =>
      _$$FeatureVectorImplFromJson(json);

  /// Standardized Z-score of the transaction amount compared to user history. Null if insufficient history.
  @override
  final double? amountZScore;

  /// Percentile of this transaction amount against user history. Null if insufficient history.
  @override
  final double? amountPercentile;

  /// Number of transactions within the last 60 minutes
  @override
  @JsonKey()
  final int velocity1Hour;

  /// Number of transactions within the last 24 hours
  @override
  @JsonKey()
  final int velocity24Hours;

  /// True if the transaction occurs between 1 AM and 5 AM local time
  @override
  @JsonKey()
  final bool isUnusualTimeOfDay;

  /// Community reported complaints against this VPA/Merchant
  @override
  @JsonKey()
  final int communityFlags;

  /// How old the beneficiary account/VPA is (in days)
  @override
  @JsonKey()
  final int beneficiaryAgeDays;

  /// Whether this is a new device or IP address
  @override
  @JsonKey()
  final bool isNewDevice;

  /// Trust score of the current device environment (0.0 to 1.0)
  @override
  @JsonKey()
  final double deviceTrustScore;

  /// Whether there was sufficient historical data to compute rolling averages
  @override
  @JsonKey()
  final bool hasSufficientHistory;

  /// Whether community intelligence data was successfully retrieved
  @override
  @JsonKey()
  final bool hasCommunityData;

  /// Timestamps of community reports for this beneficiary to calculate time-decay
  final List<DateTime> _communityReportDates;

  /// Timestamps of community reports for this beneficiary to calculate time-decay
  @override
  @JsonKey()
  List<DateTime> get communityReportDates {
    if (_communityReportDates is EqualUnmodifiableListView)
      return _communityReportDates;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_communityReportDates);
  }

  @override
  String toString() {
    return 'FeatureVector(amountZScore: $amountZScore, amountPercentile: $amountPercentile, velocity1Hour: $velocity1Hour, velocity24Hours: $velocity24Hours, isUnusualTimeOfDay: $isUnusualTimeOfDay, communityFlags: $communityFlags, beneficiaryAgeDays: $beneficiaryAgeDays, isNewDevice: $isNewDevice, deviceTrustScore: $deviceTrustScore, hasSufficientHistory: $hasSufficientHistory, hasCommunityData: $hasCommunityData, communityReportDates: $communityReportDates)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FeatureVectorImpl &&
            (identical(other.amountZScore, amountZScore) ||
                other.amountZScore == amountZScore) &&
            (identical(other.amountPercentile, amountPercentile) ||
                other.amountPercentile == amountPercentile) &&
            (identical(other.velocity1Hour, velocity1Hour) ||
                other.velocity1Hour == velocity1Hour) &&
            (identical(other.velocity24Hours, velocity24Hours) ||
                other.velocity24Hours == velocity24Hours) &&
            (identical(other.isUnusualTimeOfDay, isUnusualTimeOfDay) ||
                other.isUnusualTimeOfDay == isUnusualTimeOfDay) &&
            (identical(other.communityFlags, communityFlags) ||
                other.communityFlags == communityFlags) &&
            (identical(other.beneficiaryAgeDays, beneficiaryAgeDays) ||
                other.beneficiaryAgeDays == beneficiaryAgeDays) &&
            (identical(other.isNewDevice, isNewDevice) ||
                other.isNewDevice == isNewDevice) &&
            (identical(other.deviceTrustScore, deviceTrustScore) ||
                other.deviceTrustScore == deviceTrustScore) &&
            (identical(other.hasSufficientHistory, hasSufficientHistory) ||
                other.hasSufficientHistory == hasSufficientHistory) &&
            (identical(other.hasCommunityData, hasCommunityData) ||
                other.hasCommunityData == hasCommunityData) &&
            const DeepCollectionEquality()
                .equals(other._communityReportDates, _communityReportDates));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      amountZScore,
      amountPercentile,
      velocity1Hour,
      velocity24Hours,
      isUnusualTimeOfDay,
      communityFlags,
      beneficiaryAgeDays,
      isNewDevice,
      deviceTrustScore,
      hasSufficientHistory,
      hasCommunityData,
      const DeepCollectionEquality().hash(_communityReportDates));

  /// Create a copy of FeatureVector
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FeatureVectorImplCopyWith<_$FeatureVectorImpl> get copyWith =>
      __$$FeatureVectorImplCopyWithImpl<_$FeatureVectorImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FeatureVectorImplToJson(
      this,
    );
  }
}

abstract class _FeatureVector implements FeatureVector {
  const factory _FeatureVector(
      {final double? amountZScore,
      final double? amountPercentile,
      final int velocity1Hour,
      final int velocity24Hours,
      final bool isUnusualTimeOfDay,
      final int communityFlags,
      final int beneficiaryAgeDays,
      final bool isNewDevice,
      final double deviceTrustScore,
      final bool hasSufficientHistory,
      final bool hasCommunityData,
      final List<DateTime> communityReportDates}) = _$FeatureVectorImpl;

  factory _FeatureVector.fromJson(Map<String, dynamic> json) =
      _$FeatureVectorImpl.fromJson;

  /// Standardized Z-score of the transaction amount compared to user history. Null if insufficient history.
  @override
  double? get amountZScore;

  /// Percentile of this transaction amount against user history. Null if insufficient history.
  @override
  double? get amountPercentile;

  /// Number of transactions within the last 60 minutes
  @override
  int get velocity1Hour;

  /// Number of transactions within the last 24 hours
  @override
  int get velocity24Hours;

  /// True if the transaction occurs between 1 AM and 5 AM local time
  @override
  bool get isUnusualTimeOfDay;

  /// Community reported complaints against this VPA/Merchant
  @override
  int get communityFlags;

  /// How old the beneficiary account/VPA is (in days)
  @override
  int get beneficiaryAgeDays;

  /// Whether this is a new device or IP address
  @override
  bool get isNewDevice;

  /// Trust score of the current device environment (0.0 to 1.0)
  @override
  double get deviceTrustScore;

  /// Whether there was sufficient historical data to compute rolling averages
  @override
  bool get hasSufficientHistory;

  /// Whether community intelligence data was successfully retrieved
  @override
  bool get hasCommunityData;

  /// Timestamps of community reports for this beneficiary to calculate time-decay
  @override
  List<DateTime> get communityReportDates;

  /// Create a copy of FeatureVector
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FeatureVectorImplCopyWith<_$FeatureVectorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
