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

    final upiId = _extractUpiId(barcodeValue);
    if (upiId == null) {
      state = const ScannerState.error(message: 'Not a valid UPI QR Code.');
      return;
    }

    // Default amount for MVP (since normally we extract it from the payload or the user enters it later)
    // To trigger the rules, let's use 10,000 as a standard transfer amount for the demo
    double amount = 10000.0; 
    
    // We can also extract 'am=' from UPI string if present
    final uri = Uri.tryParse(barcodeValue);
    if (uri != null && uri.queryParameters.containsKey('am')) {
       amount = double.tryParse(uri.queryParameters['am']!) ?? amount;
    }

    final transaction = TransactionEntity(
      id: const Uuid().v4(),
      upiId: upiId,
      amount: amount,
      status: TransactionStatus.pending,
      timestamp: DateTime.now(),
    );

    state = ScannerState.processing(transaction: transaction);

    try {
      final repo = await ref.read(transactionRepositoryProvider.future);
      final engine = FraudIntelligenceEngine(repo);
      
      final result = await engine.analyzeTransaction(transaction);
      
      // Stop condition states: "Simply return the completed AnalysisResult object."
      state = ScannerState.success(result: result);
    } catch (e) {
      state = ScannerState.error(message: 'Analysis failed: ${e.toString()}');
    }
  }

  String? _extractUpiId(String rawUrl) {
    if (!rawUrl.toLowerCase().startsWith('upi://pay')) {
       // Just check if it looks like an email-style UPI
       if (rawUrl.contains('@')) return rawUrl;
       return null;
    }
    
    final uri = Uri.tryParse(rawUrl);
    if (uri == null) return null;

    final pa = uri.queryParameters['pa'];
    return pa;
  }
  
  void reset() {
    state = const ScannerState.scanning();
  }
}
