// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_summary_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$DashboardSummaryEntity {
  double? get deviceTrustScore => throw _privateConstructorUsedError;
  int get safeTransactionsCount => throw _privateConstructorUsedError;
  int get flaggedTransactionsCount => throw _privateConstructorUsedError;
  int? get communityAlertsCount => throw _privateConstructorUsedError;
  List<String> get recentAnalysisIds => throw _privateConstructorUsedError;

  /// Create a copy of DashboardSummaryEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DashboardSummaryEntityCopyWith<DashboardSummaryEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DashboardSummaryEntityCopyWith<$Res> {
  factory $DashboardSummaryEntityCopyWith(DashboardSummaryEntity value,
          $Res Function(DashboardSummaryEntity) then) =
      _$DashboardSummaryEntityCopyWithImpl<$Res, DashboardSummaryEntity>;
  @useResult
  $Res call(
      {double? deviceTrustScore,
      int safeTransactionsCount,
      int flaggedTransactionsCount,
      int? communityAlertsCount,
      List<String> recentAnalysisIds});
}

/// @nodoc
class _$DashboardSummaryEntityCopyWithImpl<$Res,
        $Val extends DashboardSummaryEntity>
    implements $DashboardSummaryEntityCopyWith<$Res> {
  _$DashboardSummaryEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DashboardSummaryEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceTrustScore = freezed,
    Object? safeTransactionsCount = null,
    Object? flaggedTransactionsCount = null,
    Object? communityAlertsCount = freezed,
    Object? recentAnalysisIds = null,
  }) {
    return _then(_value.copyWith(
      deviceTrustScore: freezed == deviceTrustScore
          ? _value.deviceTrustScore
          : deviceTrustScore // ignore: cast_nullable_to_non_nullable
              as double?,
      safeTransactionsCount: null == safeTransactionsCount
          ? _value.safeTransactionsCount
          : safeTransactionsCount // ignore: cast_nullable_to_non_nullable
              as int,
      flaggedTransactionsCount: null == flaggedTransactionsCount
          ? _value.flaggedTransactionsCount
          : flaggedTransactionsCount // ignore: cast_nullable_to_non_nullable
              as int,
      communityAlertsCount: freezed == communityAlertsCount
          ? _value.communityAlertsCount
          : communityAlertsCount // ignore: cast_nullable_to_non_nullable
              as int?,
      recentAnalysisIds: null == recentAnalysisIds
          ? _value.recentAnalysisIds
          : recentAnalysisIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DashboardSummaryEntityImplCopyWith<$Res>
    implements $DashboardSummaryEntityCopyWith<$Res> {
  factory _$$DashboardSummaryEntityImplCopyWith(
          _$DashboardSummaryEntityImpl value,
          $Res Function(_$DashboardSummaryEntityImpl) then) =
      __$$DashboardSummaryEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double? deviceTrustScore,
      int safeTransactionsCount,
      int flaggedTransactionsCount,
      int? communityAlertsCount,
      List<String> recentAnalysisIds});
}

/// @nodoc
class __$$DashboardSummaryEntityImplCopyWithImpl<$Res>
    extends _$DashboardSummaryEntityCopyWithImpl<$Res,
        _$DashboardSummaryEntityImpl>
    implements _$$DashboardSummaryEntityImplCopyWith<$Res> {
  __$$DashboardSummaryEntityImplCopyWithImpl(
      _$DashboardSummaryEntityImpl _value,
      $Res Function(_$DashboardSummaryEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of DashboardSummaryEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceTrustScore = freezed,
    Object? safeTransactionsCount = null,
    Object? flaggedTransactionsCount = null,
    Object? communityAlertsCount = freezed,
    Object? recentAnalysisIds = null,
  }) {
    return _then(_$DashboardSummaryEntityImpl(
      deviceTrustScore: freezed == deviceTrustScore
          ? _value.deviceTrustScore
          : deviceTrustScore // ignore: cast_nullable_to_non_nullable
              as double?,
      safeTransactionsCount: null == safeTransactionsCount
          ? _value.safeTransactionsCount
          : safeTransactionsCount // ignore: cast_nullable_to_non_nullable
              as int,
      flaggedTransactionsCount: null == flaggedTransactionsCount
          ? _value.flaggedTransactionsCount
          : flaggedTransactionsCount // ignore: cast_nullable_to_non_nullable
              as int,
      communityAlertsCount: freezed == communityAlertsCount
          ? _value.communityAlertsCount
          : communityAlertsCount // ignore: cast_nullable_to_non_nullable
              as int?,
      recentAnalysisIds: null == recentAnalysisIds
          ? _value._recentAnalysisIds
          : recentAnalysisIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc

class _$DashboardSummaryEntityImpl implements _DashboardSummaryEntity {
  const _$DashboardSummaryEntityImpl(
      {this.deviceTrustScore,
      required this.safeTransactionsCount,
      required this.flaggedTransactionsCount,
      this.communityAlertsCount,
      required final List<String> recentAnalysisIds})
      : _recentAnalysisIds = recentAnalysisIds;

  @override
  final double? deviceTrustScore;
  @override
  final int safeTransactionsCount;
  @override
  final int flaggedTransactionsCount;
  @override
  final int? communityAlertsCount;
  final List<String> _recentAnalysisIds;
  @override
  List<String> get recentAnalysisIds {
    if (_recentAnalysisIds is EqualUnmodifiableListView)
      return _recentAnalysisIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recentAnalysisIds);
  }

  @override
  String toString() {
    return 'DashboardSummaryEntity(deviceTrustScore: $deviceTrustScore, safeTransactionsCount: $safeTransactionsCount, flaggedTransactionsCount: $flaggedTransactionsCount, communityAlertsCount: $communityAlertsCount, recentAnalysisIds: $recentAnalysisIds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DashboardSummaryEntityImpl &&
            (identical(other.deviceTrustScore, deviceTrustScore) ||
                other.deviceTrustScore == deviceTrustScore) &&
            (identical(other.safeTransactionsCount, safeTransactionsCount) ||
                other.safeTransactionsCount == safeTransactionsCount) &&
            (identical(
                    other.flaggedTransactionsCount, flaggedTransactionsCount) ||
                other.flaggedTransactionsCount == flaggedTransactionsCount) &&
            (identical(other.communityAlertsCount, communityAlertsCount) ||
                other.communityAlertsCount == communityAlertsCount) &&
            const DeepCollectionEquality()
                .equals(other._recentAnalysisIds, _recentAnalysisIds));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      deviceTrustScore,
      safeTransactionsCount,
      flaggedTransactionsCount,
      communityAlertsCount,
      const DeepCollectionEquality().hash(_recentAnalysisIds));

  /// Create a copy of DashboardSummaryEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DashboardSummaryEntityImplCopyWith<_$DashboardSummaryEntityImpl>
      get copyWith => __$$DashboardSummaryEntityImplCopyWithImpl<
          _$DashboardSummaryEntityImpl>(this, _$identity);
}

abstract class _DashboardSummaryEntity implements DashboardSummaryEntity {
  const factory _DashboardSummaryEntity(
          {final double? deviceTrustScore,
          required final int safeTransactionsCount,
          required final int flaggedTransactionsCount,
          final int? communityAlertsCount,
          required final List<String> recentAnalysisIds}) =
      _$DashboardSummaryEntityImpl;

  @override
  double? get deviceTrustScore;
  @override
  int get safeTransactionsCount;
  @override
  int get flaggedTransactionsCount;
  @override
  int? get communityAlertsCount;
  @override
  List<String> get recentAnalysisIds;

  /// Create a copy of DashboardSummaryEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DashboardSummaryEntityImplCopyWith<_$DashboardSummaryEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}
