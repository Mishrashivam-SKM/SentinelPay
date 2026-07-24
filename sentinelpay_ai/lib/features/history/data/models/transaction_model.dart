import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../../../core/utils/boolean_converter.dart';

part 'transaction_model.g.dart';
part 'transaction_model.freezed.dart';

@freezed
class TransactionModel with _$TransactionModel {
  const TransactionModel._();

  const factory TransactionModel({
    required String id,
    @JsonKey(name: 'upi_id') required String upiId,
    required double amount,
    required String status,
    required int timestamp,
    @JsonKey(name: 'risk_analysis_id') String? riskAnalysisId,
    @Default(false) @JsonKey(name: 'is_reported') @BooleanConverter() bool isReported,
  }) = _TransactionModel;

  factory TransactionModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionModelFromJson(json);

  TransactionEntity toEntity() {
    return TransactionEntity(
      id: id,
      upiId: upiId,
      amount: amount,
      status: TransactionStatus.values.firstWhere(
        (e) => e.name == status,
        orElse: () => TransactionStatus.pending,
      ),
      timestamp: DateTime.fromMillisecondsSinceEpoch(timestamp),
      riskAnalysisId: riskAnalysisId,
      isReported: isReported,
    );
  }

  factory TransactionModel.fromEntity(TransactionEntity entity) {
    return TransactionModel(
      id: entity.id,
      upiId: entity.upiId,
      amount: entity.amount,
      status: entity.status.name,
      timestamp: entity.timestamp.millisecondsSinceEpoch,
      riskAnalysisId: entity.riskAnalysisId,
      isReported: entity.isReported,
    );
  }
}
