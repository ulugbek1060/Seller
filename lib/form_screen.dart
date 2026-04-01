import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_theme.dart';
import 'scanner_screen.dart';

enum SaleType { cash, credit }

class FormScreen extends StatefulWidget {
  final SaleType type;

  const FormScreen({super.key, required this.type});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _productCtrl = TextEditingController();
  final _costCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _imeiCtrl = TextEditingController();
  final _dillerCtrl = TextEditingController();
  final _clientNameCtrl = TextEditingController();
  final _clientPhoneCtrl = TextEditingController();
  final _downPaymentCtrl = TextEditingController();

  late final String _date;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _date =
        '${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year}';
  }

  @override
  void dispose() {
    _productCtrl.dispose();
    _costCtrl.dispose();
    _priceCtrl.dispose();
    _imeiCtrl.dispose();
    _dillerCtrl.dispose();
    _clientNameCtrl.dispose();
    _clientPhoneCtrl.dispose();
    _downPaymentCtrl.dispose();
    super.dispose();
  }

  Future<void> _scanImei() async {
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (_) => const ScannerScreen(returnResult: true),
      ),
    );
    if (result != null) {
      _imeiCtrl.text = result;
    }
  }

  String _buildFormattedText() {
    final isCash = widget.type == SaleType.cash;
    final lines = [
      'Sana: $_date',
      'Turi: ${isCash ? 'Naqd' : 'Nasiya'}',
      'Mahsulot: ${_productCtrl.text}',
      'Tan narx: ${_costCtrl.text}',
      'Sotish narx: ${_priceCtrl.text}',
      'IMEI: ${_imeiCtrl.text}',
      'Diller: ${_dillerCtrl.text}',
      'Mijoz: ${_clientNameCtrl.text}',
      'Telefon: ${_clientPhoneCtrl.text}',
      if (!isCash) 'Boshlangich: ${_downPaymentCtrl.text}',
    ];
    return lines.join('\n');
  }

  Future<void> _copyInfo() async {
    final text = _buildFormattedText();
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Copied to clipboard')));
  }

  @override
  Widget build(BuildContext context) {
    final isCash = widget.type == SaleType.cash;
    final accentColor = isCash ? AppColors.cash : AppColors.credit;
    final title = isCash ? 'Cash Sale' : 'Credit Sale';
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Field(
                    controller: _productCtrl,
                    label: 'Product name',
                    icon: Icons.inventory_2_outlined,
                    accentColor: accentColor,
                  ),
                  _Field(
                    controller: _costCtrl,
                    label: 'Cost',
                    icon: Icons.price_change_outlined,
                    keyboardType: TextInputType.number,
                    accentColor: accentColor,
                  ),
                  _Field(
                    controller: _priceCtrl,
                    label: 'Price',
                    icon: Icons.sell_outlined,
                    keyboardType: TextInputType.number,
                    accentColor: accentColor,
                  ),
                  _ImeiField(
                    controller: _imeiCtrl,
                    accentColor: accentColor,
                    onScanTap: _scanImei,
                  ),
                  _Field(
                    controller: _dillerCtrl,
                    label: 'Diller',
                    icon: Icons.store_outlined,
                    accentColor: accentColor,
                  ),
                  _Field(
                    controller: _clientNameCtrl,
                    label: 'Client name',
                    icon: Icons.person_outline,
                    accentColor: accentColor,
                  ),
                  _Field(
                    controller: _clientPhoneCtrl,
                    label: 'Client phone',
                    icon: Icons.phone_outlined,
                    keyboardType: TextInputType.phone,
                    accentColor: accentColor,
                  ),
                  if (!isCash)
                    _Field(
                      controller: _downPaymentCtrl,
                      label: 'Down payment',
                      icon: Icons.account_balance_wallet_outlined,
                      keyboardType: TextInputType.number,
                      accentColor: accentColor,
                    ),
                  const SizedBox(height: 12),
                  _DateRow(date: _date, accentColor: accentColor),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
            child: ElevatedButton.icon(
              onPressed: _copyInfo,
              icon: const Icon(Icons.copy_all),
              label: const Text('Copy Info'),
              style: ElevatedButton.styleFrom(backgroundColor: accentColor),
            ),
          ),
        ],
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  final TextInputType keyboardType;
  final Color accentColor;

  const _Field({
    required this.controller,
    required this.label,
    required this.icon,
    this.keyboardType = TextInputType.text,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: Theme.of(context).textTheme.bodyLarge,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: accentColor, size: 20),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: accentColor, width: 1.5),
          ),
        ),
      ),
    );
  }
}

class _ImeiField extends StatelessWidget {
  final TextEditingController controller;
  final Color accentColor;
  final VoidCallback onScanTap;

  const _ImeiField({
    required this.controller,
    required this.accentColor,
    required this.onScanTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        style: Theme.of(context).textTheme.bodyLarge,
        decoration: InputDecoration(
          labelText: 'IMEI',
          prefixIcon: Icon(
            Icons.sim_card_outlined,
            color: accentColor,
            size: 20,
          ),
          suffixIcon: IconButton(
            icon: Icon(Icons.qr_code_scanner, color: accentColor),
            tooltip: 'Scan barcode',
            onPressed: onScanTap,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: accentColor, width: 1.5),
          ),
        ),
      ),
    );
  }
}

class _DateRow extends StatelessWidget {
  final String date;
  final Color accentColor;

  const _DateRow({required this.date, required this.accentColor});

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(Icons.calendar_today_outlined, color: accentColor, size: 20),
          const SizedBox(width: 12),
          Text('Date', style: tt.bodySmall),
          const Spacer(),
          Text(
            date,
            style: tt.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
