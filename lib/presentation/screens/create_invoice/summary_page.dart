import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../domain/entities/invoice_item.dart';
import '../../widgets/common/invoicer_widgets.dart';

class SummaryPage extends StatefulWidget {
  final List<InvoiceItem> items;
  final String initialCurrency;
  final String initialNotes;
  final Function(String currency, String notes) onNext;
  final VoidCallback onBack;

  const SummaryPage({
    super.key,
    required this.items,
    required this.initialCurrency,
    required this.initialNotes,
    required this.onNext,
    required this.onBack,
  });

  @override
  State<SummaryPage> createState() => _SummaryPageState();
}

class _SummaryPageState extends State<SummaryPage> {
  late String _selectedCurrency;
  late TextEditingController _notesController;

  final List<String> _currencies = ['USD', 'EUR', 'GBP', 'BRL', 'MXN', 'ARS'];

  @override
  void initState() {
    super.initState();
    _selectedCurrency = widget.initialCurrency;
    _notesController = TextEditingController(text: widget.initialNotes);
  }

  double get _subtotal => widget.items.fold(0, (sum, item) => sum + item.total);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Summary'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        titleTextStyle: const TextStyle(
          fontSize: AppTypography.header,
          fontWeight: FontWeight.w800,
          color: AppColors.textPrimary,
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, size: 22),
          onPressed: widget.onBack,
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Final touches',
                  style: TextStyle(
                    fontSize: AppTypography.display,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -1,
                    color: AppColors.textPrimary,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 24),
                _buildSummaryCard(),
                const SizedBox(height: 24),
                const Text(
                  'CURRENCY',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: AppColors.textSecondary,
                    fontSize: AppTypography.tiny,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.divider.withOpacity(0.5),
                    ),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButtonFormField<String>(
                      value: _selectedCurrency,
                      items: _currencies
                          .map(
                            (c) => DropdownMenuItem(
                              value: c,
                              child: Text(
                                c,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: AppTypography.body,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (val) =>
                          setState(() => _selectedCurrency = val!),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                      ),
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'NOTES (OPTIONAL)',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: AppColors.textSecondary,
                    fontSize: AppTypography.tiny,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _notesController,
                  maxLines: 4,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: AppTypography.body,
                    color: AppColors.textPrimary,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Thank you for your business!',
                    hintStyle: TextStyle(
                      color: AppColors.textSecondary.withOpacity(0.4),
                      fontSize: AppTypography.body,
                    ),
                    fillColor: Colors.white,
                    filled: true,
                    contentPadding: const EdgeInsets.all(16),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: AppColors.divider.withOpacity(0.5),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: AppColors.primary,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                InvoicerButton(
                  label: 'Next: Preview & Send',
                  onPressed: () =>
                      widget.onNext(_selectedCurrency, _notesController.text),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1F2937),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildSummaryRow('Subtotal', _subtotal),
          const SizedBox(height: 16),
          Divider(color: Colors.white.withOpacity(0.1), thickness: 1),
          const SizedBox(height: 16),
          _buildSummaryRow('Total', _subtotal, isBold: true),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, double amount, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isBold ? AppTypography.header : AppTypography.body,
            fontWeight: isBold ? FontWeight.w800 : FontWeight.w500,
            color: isBold ? Colors.white : Colors.white.withOpacity(0.7),
          ),
        ),
        Text(
          '$_selectedCurrency ${amount.toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: isBold ? AppTypography.title : AppTypography.body,
            fontWeight: isBold ? FontWeight.w900 : FontWeight.w600,
            color: isBold ? AppColors.primary : Colors.white,
            letterSpacing: isBold ? -0.5 : 0,
          ),
        ),
      ],
    );
  }
}
