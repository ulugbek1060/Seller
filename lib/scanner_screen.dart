import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'app_theme.dart';

class ScannerScreen extends StatefulWidget {
  /// If true, pops the route with the scanned value instead of showing the result panel.
  final bool returnResult;

  const ScannerScreen({super.key, this.returnResult = false});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  final MobileScannerController _controller = MobileScannerController();
  String? _scannedValue;
  bool _isCopied = false;
  bool _hasReturned = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    if (_hasReturned) return;
    final barcode = capture.barcodes.firstOrNull;
    if (barcode == null || barcode.rawValue == null) return;
    final value = barcode.rawValue!;
    if (value == _scannedValue) return;

    if (widget.returnResult) {
      _hasReturned = true;
      _controller.stop();
      Navigator.of(context).pop(value);
      return;
    }

    setState(() {
      _scannedValue = value;
      _isCopied = false;
    });

    _controller.stop();
  }

  Future<void> _copyToClipboard() async {
    if (_scannedValue == null) return;
    await Clipboard.setData(ClipboardData(text: _scannedValue!));
    setState(() => _isCopied = true);

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Copied to clipboard'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _reset() {
    setState(() {
      _scannedValue = null;
      _isCopied = false;
    });
    _controller.start();
  }

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Barcode / QR Scanner'),
        actions: [
          IconButton(
            icon: const Icon(Icons.flash_on),
            onPressed: () => _controller.toggleTorch(),
            tooltip: 'Toggle flash',
          ),
          IconButton(
            icon: const Icon(Icons.flip_camera_ios),
            onPressed: () => _controller.switchCamera(),
            tooltip: 'Switch camera',
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            flex: 3,
            child: Stack(
              alignment: Alignment.center,
              children: [
                MobileScanner(
                  controller: _controller,
                  onDetect: _onDetect,
                ),
                if (_scannedValue == null)
                  Container(
                    width: 250,
                    height: 250,
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.cash, width: 2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              color: AppColors.surface,
              child: _scannedValue == null
                  ? Center(
                      child: Text(
                        'Point camera at a barcode or QR code',
                        style: tt.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _scannedValue!,
                          style: tt.titleMedium,
                          textAlign: TextAlign.center,
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton.icon(
                              onPressed: _isCopied ? null : _copyToClipboard,
                              icon: Icon(
                                _isCopied ? Icons.check : Icons.copy,
                              ),
                              label: Text(_isCopied ? 'Copied' : 'Copy'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.cash,
                              ),
                            ),
                            const SizedBox(width: 16),
                            OutlinedButton.icon(
                              onPressed: _reset,
                              icon: const Icon(Icons.qr_code_scanner),
                              label: const Text('Scan again'),
                            ),
                          ],
                        ),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
