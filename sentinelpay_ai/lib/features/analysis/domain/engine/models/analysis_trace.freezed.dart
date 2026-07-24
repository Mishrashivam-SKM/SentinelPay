// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'analysis_trace.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AnalysisTrace _$AnalysisTraceFromJson(Map<String, dynamic> json) {
  return _AnalysisTrace.fromJson(json);
}

/// @nodoc
mixin _$AnalysisTrace {
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  TraceStatus get status => throw _privateConstructorUsedError;
  int get durationMs => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;
  List<String> get details => throw _privateConstructorUsedError;

  /// Serializes this AnalysisTrace to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AnalysisTrace
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AnalysisTraceCopyWith<AnalysisTrace> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnalysisTraceCopyWith<$Res> {
  factory $AnalysisTraceCopyWith(
          AnalysisTrace value, $Res Function(AnalysisTrace) then) =
      _$AnalysisTraceCopyWithImpl<$Res, AnalysisTrace>;
  @useResult
  $Res call(
      {String title,
      String description,
      TraceStatus status,
      int durationMs,
      DateTime timestamp,
      List<String> details});
}

/// @nodoc
class _$AnalysisTraceCopyWithImpl<$Res, $Val extends AnalysisTrace>
    implements $AnalysisTraceCopyWith<$Res> {
  _$AnalysisTraceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AnalysisTrace
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? description = null,
    Object? status = null,
    Object? durationMs = null,
    Object? timestamp = null,
    Object? details = null,
  }) {
    return _then(_value.copyWith(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as TraceStatus,
      durationMs: null == durationMs
          ? _value.durationMs
          : durationMs // ignore: cast_nullable_to_non_nullable
              as int,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      details: null == details
          ? _value.details
          : details // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AnalysisTraceImplCopyWith<$Res>
    implements $AnalysisTraceCopyWith<$Res> {
  factory _$$AnalysisTraceImplCopyWith(
          _$AnalysisTraceImpl value, $Res Function(_$AnalysisTraceImpl) then) =
      __$$AnalysisTraceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String title,
      String description,
      TraceStatus status,
      int durationMs,
      DateTime timestamp,
      List<String> details});
}

/// @nodoc
class __$$AnalysisTraceImplCopyWithImpl<$Res>
    extends _$AnalysisTraceCopyWithImpl<$Res, _$AnalysisTraceImpl>
    implements _$$AnalysisTraceImplCopyWith<$Res> {
  __$$AnalysisTraceImplCopyWithImpl(
      _$AnalysisTraceImpl _value, $Res Function(_$AnalysisTraceImpl) _then)
      : super(_value, _then);

  /// Create a copy of AnalysisTrace
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? description = null,
    Object? status = null,
    Object? durationMs = null,
    Object? timestamp = null,
    Object? details = null,
  }) {
    return _then(_$AnalysisTraceImpl(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as TraceStatus,
      durationMs: null == durationMs
          ? _value.durationMs
          : durationMs // ignore: cast_nullable_to_non_nullable
              as int,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      details: null == details
          ? _value._details
          : details // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AnalysisTraceImpl implements _AnalysisTrace {
  const _$AnalysisTraceImpl(
      {required this.title,
      required this.description,
      required this.status,
      required this.durationMs,
      required this.timestamp,
      final List<String> details = const []})
      : _details = details;

  factory _$AnalysisTraceImpl.fromJson(Map<String, dynamic> json) =>
      _$$AnalysisTraceImplFromJson(json);

  @override
  final String title;
  @override
  final String description;
  @override
  final TraceStatus status;
  @override
  final int durationMs;
  @override
  final DateTime timestamp;
  final List<String> _details;
  @override
  @JsonKey()
  List<String> get details {
    if (_details is EqualUnmodifiableListView) return _details;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_details);
  }

  @override
  String toString() {
    return 'AnalysisTrace(title: $title, description: $description, status: $status, durationMs: $durationMs, timestamp: $timestamp, details: $details)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnalysisTraceImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.durationMs, durationMs) ||
                other.durationMs == durationMs) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            const DeepCollectionEquality().equals(other._details, _details));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, title, description, status,
      durationMs, timestamp, const DeepCollectionEquality().hash(_details));

  /// Create a copy of AnalysisTrace
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnalysisTraceImplCopyWith<_$AnalysisTraceImpl> get copyWith =>
      __$$AnalysisTraceImplCopyWithImpl<_$AnalysisTraceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AnalysisTraceImplToJson(
      this,
    );
  }
}

abstract class _AnalysisTrace implements AnalysisTrace {
  const factory _AnalysisTrace(
      {required final String title,
      required final String description,
      required final TraceStatus status,
      required final int durationMs,
      required final DateTime timestamp,
      final List<String> details}) = _$AnalysisTraceImpl;

  factory _AnalysisTrace.fromJson(Map<String, dynamic> json) =
      _$AnalysisTraceImpl.fromJson;

  @override
  String get title;
  @override
  String get description;
  @override
  TraceStatus get status;
  @override
  int get durationMs;
  @override
  DateTime get timestamp;
  @override
  List<String> get details;

  /// Create a copy of AnalysisTrace
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnalysisTraceImplCopyWith<_$AnalysisTraceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
