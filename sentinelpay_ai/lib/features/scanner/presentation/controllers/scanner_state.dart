import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sentinelpay_ai/features/analysis/domain/entities/risk_analysis_entity.dart';
import 'package:sentinelpay_ai/features/history/domain/entities/transaction_entity.dart';

part 'scanner_state.freezed.dart';

@freezed
class ScannerState with _$ScannerState {
  const factory ScannerState.scanning() = _Scanning;
  const factory ScannerState.processing({required TransactionEntity transaction}) = _Processing;
  const factory ScannerState.success({required RiskAnalysisEntity result}) = _Success;
  const factory ScannerState.error({required String message}) = _Error;
}
