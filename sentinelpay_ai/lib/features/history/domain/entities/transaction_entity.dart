import 'package:equatable/equatable.dart';

enum TransactionStatus { pending, approved, declined, flagged }

/// Core domain entity for a scanned UPI transaction
class TransactionEntity extends Equatable {
  final String id;
  final String upiId;
  final double amount;
  final TransactionStatus status;
  final DateTime timestamp;
  final String? riskAnalysisId;
  final bool isReported;

  const TransactionEntity({
    required this.id,
    required this.upiId,
    required this.amount,
    required this.status,
    required this.timestamp,
    this.riskAnalysisId,
    this.isReported = false,
  });

  TransactionEntity copyWith({
    String? id,
    String? upiId,
    double? amount,
    TransactionStatus? status,
    DateTime? timestamp,
    String? riskAnalysisId,
    bool? isReported,
  }) {
    return TransactionEntity(
      id: id ?? this.id,
      upiId: upiId ?? this.upiId,
      amount: amount ?? this.amount,
      status: status ?? this.status,
      timestamp: timestamp ?? this.timestamp,
      riskAnalysisId: riskAnalysisId ?? this.riskAnalysisId,
      isReported: isReported ?? this.isReported,
    );
  }

  @override
  List<Object?> get props => [
        id,
        upiId,
        amount,
        status,
        timestamp,
        riskAnalysisId,
        isReported,
      ];
}
