// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TransactionModel _$TransactionModelFromJson(Map<String, dynamic> json) {
  return _TransactionModel.fromJson(json);
}

/// @nodoc
mixin _$TransactionModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'upi_id')
  String get upiId => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  @JsonKey(name: 'payee_name')
  String? get payeeName => throw _privateConstructorUsedError;
  @JsonKey(name: 'transaction_note')
  String? get transactionNote => throw _privateConstructorUsedError;
  @JsonKey(name: 'transaction_reference')
  String? get transactionReference => throw _privateConstructorUsedError;
  @JsonKey(name: 'merchant_category')
  String? get merchantCategory => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  int get timestamp => throw _privateConstructorUsedError;
  @JsonKey(name: 'risk_analysis_id')
  String? get riskAnalysisId => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_reported')
  @BooleanConverter()
  bool get isReported => throw _privateConstructorUsedError;

  /// Serializes this TransactionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransactionModelCopyWith<TransactionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransactionModelCopyWith<$Res> {
  factory $TransactionModelCopyWith(
          TransactionModel value, $Res Function(TransactionModel) then) =
      _$TransactionModelCopyWithImpl<$Res, TransactionModel>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'upi_id') String upiId,
      double amount,
      @JsonKey(name: 'payee_name') String? payeeName,
      @JsonKey(name: 'transaction_note') String? transactionNote,
      @JsonKey(name: 'transaction_reference') String? transactionReference,
      @JsonKey(name: 'merchant_category') String? merchantCategory,
      String currency,
      String status,
      int timestamp,
      @JsonKey(name: 'risk_analysis_id') String? riskAnalysisId,
      @JsonKey(name: 'is_reported') @BooleanConverter() bool isReported});
}

/// @nodoc
class _$TransactionModelCopyWithImpl<$Res, $Val extends TransactionModel>
    implements $TransactionModelCopyWith<$Res> {
  _$TransactionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? upiId = null,
    Object? amount = null,
    Object? payeeName = freezed,
    Object? transactionNote = freezed,
    Object? transactionReference = freezed,
    Object? merchantCategory = freezed,
    Object? currency = null,
    Object? status = null,
    Object? timestamp = null,
    Object? riskAnalysisId = freezed,
    Object? isReported = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      upiId: null == upiId
          ? _value.upiId
          : upiId // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      payeeName: freezed == payeeName
          ? _value.payeeName
          : payeeName // ignore: cast_nullable_to_non_nullable
              as String?,
      transactionNote: freezed == transactionNote
          ? _value.transactionNote
          : transactionNote // ignore: cast_nullable_to_non_nullable
              as String?,
      transactionReference: freezed == transactionReference
          ? _value.transactionReference
          : transactionReference // ignore: cast_nullable_to_non_nullable
              as String?,
      merchantCategory: freezed == merchantCategory
          ? _value.merchantCategory
          : merchantCategory // ignore: cast_nullable_to_non_nullable
              as String?,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as int,
      riskAnalysisId: freezed == riskAnalysisId
          ? _value.riskAnalysisId
          : riskAnalysisId // ignore: cast_nullable_to_non_nullable
              as String?,
      isReported: null == isReported
          ? _value.isReported
          : isReported // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TransactionModelImplCopyWith<$Res>
    implements $TransactionModelCopyWith<$Res> {
  factory _$$TransactionModelImplCopyWith(_$TransactionModelImpl value,
          $Res Function(_$TransactionModelImpl) then) =
      __$$TransactionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'upi_id') String upiId,
      double amount,
      @JsonKey(name: 'payee_name') String? payeeName,
      @JsonKey(name: 'transaction_note') String? transactionNote,
      @JsonKey(name: 'transaction_reference') String? transactionReference,
      @JsonKey(name: 'merchant_category') String? merchantCategory,
      String currency,
      String status,
      int timestamp,
      @JsonKey(name: 'risk_analysis_id') String? riskAnalysisId,
      @JsonKey(name: 'is_reported') @BooleanConverter() bool isReported});
}

/// @nodoc
class __$$TransactionModelImplCopyWithImpl<$Res>
    extends _$TransactionModelCopyWithImpl<$Res, _$TransactionModelImpl>
    implements _$$TransactionModelImplCopyWith<$Res> {
  __$$TransactionModelImplCopyWithImpl(_$TransactionModelImpl _value,
      $Res Function(_$TransactionModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of TransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? upiId = null,
    Object? amount = null,
    Object? payeeName = freezed,
    Object? transactionNote = freezed,
    Object? transactionReference = freezed,
    Object? merchantCategory = freezed,
    Object? currency = null,
    Object? status = null,
    Object? timestamp = null,
    Object? riskAnalysisId = freezed,
    Object? isReported = null,
  }) {
    return _then(_$TransactionModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      upiId: null == upiId
          ? _value.upiId
          : upiId // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      payeeName: freezed == payeeName
          ? _value.payeeName
          : payeeName // ignore: cast_nullable_to_non_nullable
              as String?,
      transactionNote: freezed == transactionNote
          ? _value.transactionNote
          : transactionNote // ignore: cast_nullable_to_non_nullable
              as String?,
      transactionReference: freezed == transactionReference
          ? _value.transactionReference
          : transactionReference // ignore: cast_nullable_to_non_nullable
              as String?,
      merchantCategory: freezed == merchantCategory
          ? _value.merchantCategory
          : merchantCategory // ignore: cast_nullable_to_non_nullable
              as String?,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as int,
      riskAnalysisId: freezed == riskAnalysisId
          ? _value.riskAnalysisId
          : riskAnalysisId // ignore: cast_nullable_to_non_nullable
              as String?,
      isReported: null == isReported
          ? _value.isReported
          : isReported // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TransactionModelImpl extends _TransactionModel {
  const _$TransactionModelImpl(
      {required this.id,
      @JsonKey(name: 'upi_id') required this.upiId,
      required this.amount,
      @JsonKey(name: 'payee_name') this.payeeName,
      @JsonKey(name: 'transaction_note') this.transactionNote,
      @JsonKey(name: 'transaction_reference') this.transactionReference,
      @JsonKey(name: 'merchant_category') this.merchantCategory,
      this.currency = 'INR',
      required this.status,
      required this.timestamp,
      @JsonKey(name: 'risk_analysis_id') this.riskAnalysisId,
      @JsonKey(name: 'is_reported')
      @BooleanConverter()
      this.isReported = false})
      : super._();

  factory _$TransactionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransactionModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'upi_id')
  final String upiId;
  @override
  final double amount;
  @override
  @JsonKey(name: 'payee_name')
  final String? payeeName;
  @override
  @JsonKey(name: 'transaction_note')
  final String? transactionNote;
  @override
  @JsonKey(name: 'transaction_reference')
  final String? transactionReference;
  @override
  @JsonKey(name: 'merchant_category')
  final String? merchantCategory;
  @override
  @JsonKey()
  final String currency;
  @override
  final String status;
  @override
  final int timestamp;
  @override
  @JsonKey(name: 'risk_analysis_id')
  final String? riskAnalysisId;
  @override
  @JsonKey(name: 'is_reported')
  @BooleanConverter()
  final bool isReported;

  @override
  String toString() {
    return 'TransactionModel(id: $id, upiId: $upiId, amount: $amount, payeeName: $payeeName, transactionNote: $transactionNote, transactionReference: $transactionReference, merchantCategory: $merchantCategory, currency: $currency, status: $status, timestamp: $timestamp, riskAnalysisId: $riskAnalysisId, isReported: $isReported)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.upiId, upiId) || other.upiId == upiId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.payeeName, payeeName) ||
                other.payeeName == payeeName) &&
            (identical(other.transactionNote, transactionNote) ||
                other.transactionNote == transactionNote) &&
            (identical(other.transactionReference, transactionReference) ||
                other.transactionReference == transactionReference) &&
            (identical(other.merchantCategory, merchantCategory) ||
                other.merchantCategory == merchantCategory) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.riskAnalysisId, riskAnalysisId) ||
                other.riskAnalysisId == riskAnalysisId) &&
            (identical(other.isReported, isReported) ||
                other.isReported == isReported));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      upiId,
      amount,
      payeeName,
      transactionNote,
      transactionReference,
      merchantCategory,
      currency,
      status,
      timestamp,
      riskAnalysisId,
      isReported);

  /// Create a copy of TransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransactionModelImplCopyWith<_$TransactionModelImpl> get copyWith =>
      __$$TransactionModelImplCopyWithImpl<_$TransactionModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransactionModelImplToJson(
      this,
    );
  }
}

abstract class _TransactionModel extends TransactionModel {
  const factory _TransactionModel(
      {required final String id,
      @JsonKey(name: 'upi_id') required final String upiId,
      required final double amount,
      @JsonKey(name: 'payee_name') final String? payeeName,
      @JsonKey(name: 'transaction_note') final String? transactionNote,
      @JsonKey(name: 'transaction_reference')
      final String? transactionReference,
      @JsonKey(name: 'merchant_category') final String? merchantCategory,
      final String currency,
      required final String status,
      required final int timestamp,
      @JsonKey(name: 'risk_analysis_id') final String? riskAnalysisId,
      @JsonKey(name: 'is_reported')
      @BooleanConverter()
      final bool isReported}) = _$TransactionModelImpl;
  const _TransactionModel._() : super._();

  factory _TransactionModel.fromJson(Map<String, dynamic> json) =
      _$TransactionModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'upi_id')
  String get upiId;
  @override
  double get amount;
  @override
  @JsonKey(name: 'payee_name')
  String? get payeeName;
  @override
  @JsonKey(name: 'transaction_note')
  String? get transactionNote;
  @override
  @JsonKey(name: 'transaction_reference')
  String? get transactionReference;
  @override
  @JsonKey(name: 'merchant_category')
  String? get merchantCategory;
  @override
  String get currency;
  @override
  String get status;
  @override
  int get timestamp;
  @override
  @JsonKey(name: 'risk_analysis_id')
  String? get riskAnalysisId;
  @override
  @JsonKey(name: 'is_reported')
  @BooleanConverter()
  bool get isReported;

  /// Create a copy of TransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransactionModelImplCopyWith<_$TransactionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
