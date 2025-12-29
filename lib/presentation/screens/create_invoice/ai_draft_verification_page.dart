import 'package:flutter/material.dart';
import '../../../domain/entities/invoice.dart';
import '../../../core/constants/app_constants.dart';
import '../../widgets/common/invoicer_widgets.dart';

class AiDraftVerificationPage extends StatefulWidget {
  final Invoice draftInvoice;
  final Function(Invoice) onConfirm;

  const AiDraftVerificationPage({
    super.key,
    required this.draftInvoice,
    required this.onConfirm,
  });

  @override
  State<AiDraftVerificationPage> createState() =>
      _AiDraftVerificationPageState();
}

class _AiDraftVerificationPageState extends State<AiDraftVerificationPage> {
  late Invoice _editableInvoice;

  @override
  void initState() {
    super.initState();
    _editableInvoice = widget.draftInvoice;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Verify AI Draft'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: const TextStyle(
          fontSize: AppTypography.header,
          fontWeight: FontWeight.w800,
          color: AppColors.textPrimary,
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildSectionHeader('Client info'),
                  _buildConfidenceTile(
                    label: 'Name',
                    value: _editableInvoice.client.name,
                    isLowConfidence:
                        _editableInvoice.client.name == 'Unknown Client',
                  ),
                  _buildConfidenceTile(
                    label: 'Email',
                    value: _editableInvoice.client.email ?? 'Not found',
                    isLowConfidence: _editableInvoice.client.email == null,
                  ),
                  const SizedBox(height: 20),
                  _buildSectionHeader('Items'),
                  ..._editableInvoice.items.map(
                    (item) => Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.divider.withOpacity(0.5),
                        ),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                        title: Text(
                          item.description,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: AppTypography.body,
                          ),
                        ),
                        subtitle: Text(
                          '${item.quantity} x \$${item.unitPrice.toStringAsFixed(2)}',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: AppTypography.label,
                          ),
                        ),
                        trailing: Text(
                          '\$${item.total.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: AppTypography.body,
                            letterSpacing: -0.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  InvoicerButton(
                    label: 'Confirm & Continue',
                    onPressed: () => widget.onConfirm(_editableInvoice),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, left: 4),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          color: AppColors.textSecondary,
          fontSize: AppTypography.tiny,
          fontWeight: FontWeight.w800,
          letterSpacing: 1,
        ),
      ),
    );
  }

  Widget _buildConfidenceTile({
    required String label,
    required String value,
    required bool isLowConfidence,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isLowConfidence ? const Color(0xFFFFF7ED) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isLowConfidence
              ? const Color(0xFFFED7AA)
              : AppColors.divider.withOpacity(0.5),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                label,
                style: TextStyle(
                  color: AppColors.textSecondary.withOpacity(0.8),
                  fontSize: AppTypography.tiny,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (isLowConfidence) ...[
                const SizedBox(width: 4),
                const Icon(
                  Icons.warning_amber_rounded,
                  color: Color(0xFFF97316),
                  size: 14,
                ),
              ],
            ],
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: AppTypography.body,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
