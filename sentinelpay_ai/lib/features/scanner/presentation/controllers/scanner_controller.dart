import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import 'package:sentinelpay_ai/shared/providers/core_providers.dart';
import 'package:sentinelpay_ai/features/history/domain/entities/transaction_entity.dart';
import 'scanner_state.dart';
import 'package:sentinelpay_ai/features/analysis/domain/engine/fraud_intelligence_engine.dart';

part 'scanner_controller.g.dart';

@riverpod
class ScannerController extends _$ScannerController {
  
  @override
  ScannerState build() {
    return const ScannerState.scanning();
  }

  /// Extracts UPI ID and triggers analysis
  Future<void> processBarcode(String? barcodeValue) async {
    final isProcessing = state.maybeWhen(
      processing: (_) => true,
      success: (_) => true,
      orElse: () => false,
    );
    if (isProcessing) return;

    if (barcodeValue == null || barcodeValue.isEmpty) {
      state = const ScannerState.error(message: 'Invalid QR Code scanned.');
      return;
    }

    final transaction = _parseUpiPayload(barcodeValue);
    if (transaction == null) {
      state = const ScannerState.error(message: 'Not a valid UPI QR Code.');
      return;
    }

    state = ScannerState.processing(transaction: transaction);

    try {
      final repo = await ref.read(transactionRepositoryProvider.future);
      final engine = FraudIntelligenceEngine(repo);
      
      final result = await engine.analyzeTransaction(transaction);
      
      state = ScannerState.success(result: result);
    } catch (e) {
      state = ScannerState.error(message: 'Analysis failed: ${e.toString()}');
    }
  }

  TransactionEntity? _parseUpiPayload(String rawUrl) {
    String? pa, pn, am, tn, tr, mc, cu;

    if (rawUrl.toLowerCase().startsWith('upi://pay')) {
      final uri = Uri.tryParse(rawUrl);
      if (uri == null) return null;

      pa = uri.queryParameters['pa'];
      pn = uri.queryParameters['pn'];
      am = uri.queryParameters['am'];
      tn = uri.queryParameters['tn'];
      tr = uri.queryParameters['tr'];
      mc = uri.queryParameters['mc'];
      cu = uri.queryParameters['cu'];
    } else {
      // Manual entry fallback validation
      final isValidUpi = RegExp(r'^[a-zA-Z0-9.\-_]{2,256}@[a-zA-Z]{2,64}$').hasMatch(rawUrl);
      if (!isValidUpi) return null;
      pa = rawUrl;
    }

    if (pa == null || pa.isEmpty) return null;

    double amount = 10000.0; // Default amount for demo
    if (am != null) {
      amount = double.tryParse(am) ?? amount;
    }

    return TransactionEntity(
      id: const Uuid().v4(),
      upiId: pa,
      amount: amount,
      payeeName: pn,
      transactionNote: tn,
      transactionReference: tr,
      merchantCategory: mc,
      currency: cu ?? 'INR',
      status: TransactionStatus.pending,
      timestamp: DateTime.now(),
    );
  }
  
  void reset() {
    state = const ScannerState.scanning();
  }
}
