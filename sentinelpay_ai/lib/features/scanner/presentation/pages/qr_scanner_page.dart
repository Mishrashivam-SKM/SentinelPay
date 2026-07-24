import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:sentinelpay_ai/core/constants/app_colors.dart';
import 'package:sentinelpay_ai/features/scanner/presentation/controllers/scanner_controller.dart';
import 'package:sentinelpay_ai/features/scanner/presentation/controllers/scanner_state.dart';

class QRScannerPage extends ConsumerStatefulWidget {
  const QRScannerPage({super.key});

  @override
  ConsumerState<QRScannerPage> createState() => _QRScannerPageState();
}

class _QRScannerPageState extends ConsumerState<QRScannerPage> with SingleTickerProviderStateMixin {
  late MobileScannerController _cameraController;
  late AnimationController _animationController;
  final TextEditingController _upiController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _cameraController = MobileScannerController(
      detectionSpeed: DetectionSpeed.normal,
      facing: CameraFacing.back,
      torchEnabled: false,
    );

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _cameraController.dispose();
    _animationController.dispose();
    _upiController.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    final state = ref.read(scannerControllerProvider);
    
    state.maybeWhen(
      scanning: () {
        final List<Barcode> barcodes = capture.barcodes;
        if (barcodes.isNotEmpty && barcodes.first.rawValue != null) {
          HapticFeedback.heavyImpact();
          _cameraController.stop(); // Freeze camera
          ref.read(scannerControllerProvider.notifier).processBarcode(barcodes.first.rawValue!);
        }
      },
      orElse: () {},
    );
  }

  void _showManualEntry() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 24,
            right: 24,
            top: 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Manual UPI Entry',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _upiController,
                decoration: InputDecoration(
                  hintText: 'Enter UPI ID (e.g. user@bank)',
                  filled: true,
                  fillColor: AppColors.background,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                autofocus: true,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  final text = _upiController.text.trim();
                  if (text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please enter a UPI ID')));
                    return;
                  }
                  
                  final isValidUpi = RegExp(r'^[a-zA-Z0-9.\-_]{2,256}@[a-zA-Z]{2,64}$').hasMatch(text);
                  if (!isValidUpi) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Invalid format. Example: name@bank')));
                    return;
                  }
                  
                  Navigator.pop(context);
                  _cameraController.stop(); // Freeze camera
                  ref.read(scannerControllerProvider.notifier).processBarcode(text);
                },
                child: const Text('Analyze'),
              ),
              const SizedBox(height: 24),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final scannerState = ref.watch(scannerControllerProvider);

    // Watch for success to trigger navigation
    ref.listen<ScannerState>(scannerControllerProvider, (previous, next) {
      next.maybeWhen(
        success: (result) {
           HapticFeedback.heavyImpact();
           context.pushReplacement('/analysis', extra: result);
        },
        error: (msg) {
           _cameraController.start(); // unfreeze camera
           ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
           ref.read(scannerControllerProvider.notifier).reset();
        },
        orElse: () {},
      );
    });

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Camera Preview
          MobileScanner(
            controller: _cameraController,
            onDetect: _onDetect,
            errorBuilder: (context, error, child) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.videocam_off, color: Colors.white54, size: 48),
                    const SizedBox(height: 16),
                    const Text(
                      'Camera permission denied or unavailable.',
                      style: TextStyle(color: Colors.white54),
                    ),
                    const SizedBox(height: 16),
                    OutlinedButton(
                      onPressed: _showManualEntry,
                      child: const Text('Use Manual Entry'),
                    )
                  ],
                ),
              );
            },
          ),
          
          // UI Overlay
          SafeArea(
            child: Column(
              children: [
                // Top Bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white),
                        onPressed: () => context.pop(), // Or navigate home
                      ),
                      const Text(
                        'Scan to Pay securely',
                        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      ValueListenableBuilder(
                        valueListenable: _cameraController,
                        builder: (context, state, child) {
                          if (state.torchState == TorchState.unavailable) {
                            return const SizedBox.shrink();
                          }
                          return IconButton(
                            icon: Icon(
                              state.torchState == TorchState.on ? Icons.flash_on : Icons.flash_off,
                              color: state.torchState == TorchState.on ? AppColors.primary : Colors.white,
                            ),
                            onPressed: () => _cameraController.toggleTorch(),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                
                const Spacer(),

                // Scanner Reticle
                Center(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Dark Overlay outside the box could go here, but omitted for simplicity
                      
                      // Scanner Box
                      Container(
                        width: 250,
                        height: 250,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white30, width: 2),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: AnimatedBuilder(
                            animation: _animationController,
                            builder: (context, child) {
                              return Align(
                                alignment: Alignment(0, -1.0 + (_animationController.value * 2)),
                                child: Container(
                                  height: 3,
                                  width: 250,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        AppColors.primary.withAlpha(0),
                                        AppColors.primary,
                                        AppColors.primary.withAlpha(0),
                                      ],
                                      stops: const [0.0, 0.5, 1.0],
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: AppColors.primary.withAlpha(128),
                                        blurRadius: 10,
                                        spreadRadius: 2,
                                      )
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      
                      // Processing lock overlay
                      scannerState.maybeWhen(
                        processing: (_) => TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0.0, end: 1.0),
                          duration: const Duration(milliseconds: 300),
                          builder: (context, value, child) {
                            return Container(
                              width: 250,
                              height: 250,
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.8 * value),
                                borderRadius: BorderRadius.circular(24),
                                border: Border.all(color: AppColors.primary.withValues(alpha: value), width: 4 * value),
                              ),
                              child: Opacity(
                                opacity: value,
                                child: const Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.lock_outline, color: AppColors.primary, size: 48),
                                    SizedBox(height: 16),
                                    Text('AI Analysis running...', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                        orElse: () => const SizedBox.shrink(),
                      ),
                    ],
                  ),
                ),

                const Spacer(),
                
                // Bottom Bar
                Padding(
                  padding: const EdgeInsets.only(bottom: 32),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white24,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        ),
                        icon: const Icon(Icons.keyboard),
                        label: const Text('Manual Entry'),
                        onPressed: _showManualEntry,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
