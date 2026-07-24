import 'package:equatable/equatable.dart';

enum TransactionStatus { pending, approved, declined, flagged }

/// Core domain entity for a scanned UPI transaction
class TransactionEntity extends Equatable {
  final String id;
  final String upiId; // pa
  final double amount; // am
  final String? payeeName; // pn
  final String? transactionNote; // tn
  final String? transactionReference; // tr
  final String? merchantCategory; // mc
  final String currency; // cu
  final TransactionStatus status;
  final DateTime timestamp;
  final String? riskAnalysisId;
  final bool isReported;

  const TransactionEntity({
    required this.id,
    required this.upiId,
    required this.amount,
    this.payeeName,
    this.transactionNote,
    this.transactionReference,
    this.merchantCategory,
    this.currency = 'INR',
    required this.status,
    required this.timestamp,
    this.riskAnalysisId,
    this.isReported = false,
  });

  TransactionEntity copyWith({
    String? id,
    String? upiId,
    double? amount,
    String? payeeName,
    String? transactionNote,
    String? transactionReference,
    String? merchantCategory,
    String? currency,
    TransactionStatus? status,
    DateTime? timestamp,
    String? riskAnalysisId,
    bool? isReported,
  }) {
    return TransactionEntity(
      id: id ?? this.id,
      upiId: upiId ?? this.upiId,
      amount: amount ?? this.amount,
      payeeName: payeeName ?? this.payeeName,
      transactionNote: transactionNote ?? this.transactionNote,
      transactionReference: transactionReference ?? this.transactionReference,
      merchantCategory: merchantCategory ?? this.merchantCategory,
      currency: currency ?? this.currency,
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
        payeeName,
        transactionNote,
        transactionReference,
        merchantCategory,
        currency,
        status,
        timestamp,
        riskAnalysisId,
        isReported,
      ];
}
