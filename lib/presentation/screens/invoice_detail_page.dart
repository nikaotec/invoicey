import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_constants.dart';
import '../../domain/entities/invoice.dart';
import '../../domain/entities/invoice_item.dart';
import '../widgets/common/invoicer_widgets.dart';
import '../providers/invoice_provider.dart';
import '../../core/services/pdf_service.dart';
import '../widgets/add_item_dialog.dart';

class InvoiceDetailPage extends StatelessWidget {
  final Invoice invoice;

  const InvoiceDetailPage({super.key, required this.invoice});

  @override
  Widget build(BuildContext context) {
    // Hardcoded tax and discount for UI demo as per plan
    final double subtotal =
        invoice.subtotal; // Using subtotal from invoice entity
    final double taxRate = 0.10;
    final double taxAmount = subtotal * taxRate;
    final double discountAmount = 0.00;
    final double totalAmount = subtotal + taxAmount - discountAmount;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Invoice #${invoice.invoiceNumber}',
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: AppTypography.header,
            color: AppColors.textPrimary,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.blue,
            size: 20,
          ),
          onPressed: () => Navigator.of(context).pop(),
          tooltip: 'Back',
        ),
        leadingWidth: 80,
        actions: [
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Edit functionality coming soon'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child: const Text(
              'Edit',
              style: TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.w700,
                fontSize: AppTypography.body,
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              Center(
                child: Column(
                  children: [
                    const Text(
                      'TOTAL DUE',
                      style: TextStyle(
                        fontSize: AppTypography.tiny,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textSecondary,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      NumberFormat.simpleCurrency(
                        name: invoice.currency,
                      ).format(totalAmount),
                      style: const TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.w900,
                        color: AppColors.textPrimary,
                        letterSpacing: -1,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _StatusPill(status: invoice.status),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // Bill To Section
              const Text(
                'BILL TO',
                style: TextStyle(
                  fontSize: AppTypography.tiny,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textSecondary,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 8),
              InkWell(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Client details coming soon'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppColors.divider.withOpacity(0.5),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.02),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: const Color(
                          0xFFC4D7C4,
                        ), // Sage green placeholder
                        child: Text(
                          invoice.client.name.substring(0, 1).toUpperCase(),
                          style: const TextStyle(
                            color: Color(0xFF4A6161),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              invoice.client.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: AppTypography.body,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            Text(
                              invoice.client.email ?? '',
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: AppTypography.label,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right_rounded,
                        color: AppColors.textSecondary,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Dates Row
              Row(
                children: [
                  Expanded(
                    child: _DateCard(label: 'ISSUED DATE', date: invoice.date),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _DateCard(label: 'DUE DATE', date: invoice.dueDate),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // Line Items
              const Text(
                'LINE ITEMS',
                style: TextStyle(
                  fontSize: AppTypography.tiny,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textSecondary,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.divider.withOpacity(0.5)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.02),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    ...invoice.items.map(
                      (item) =>
                          _LineItemRow(item: item, currency: invoice.currency),
                    ),
                    const Divider(height: 1, color: AppColors.divider),
                    InkWell(
                      onTap: () async {
                        final newItem = await showDialog<InvoiceItem>(
                          context: context,
                          builder: (context) => const AddItemDialog(),
                        );

                        if (newItem != null && context.mounted) {
                          // Create updated invoice with new item
                          final updatedInvoice = invoice.copyWith(
                            items: [...invoice.items, newItem],
                          );

                          // Save the updated invoice
                          await context.read<InvoiceProvider>().saveInvoice(
                            updatedInvoice,
                          );

                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Item added successfully'),
                                backgroundColor: AppColors.success,
                                duration: Duration(seconds: 2),
                              ),
                            );
                            // Refresh by popping and letting dashboard reload
                            Navigator.pop(context);
                          }
                        }
                      },
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(16),
                        bottomRight: Radius.circular(16),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(
                              Icons.add_rounded,
                              color: Colors.blue,
                              size: 18,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Add Item',
                              style: TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.w700,
                                fontSize: AppTypography.label,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Payment Summary
              const Text(
                'PAYMENT SUMMARY',
                style: TextStyle(
                  fontSize: AppTypography.tiny,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textSecondary,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.divider.withOpacity(0.5)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.02),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    _SummaryRow(
                      label: 'Subtotal',
                      amount: subtotal,
                      currency: invoice.currency,
                    ),
                    const SizedBox(height: 12),
                    _SummaryRow(
                      label: 'Tax (10%)',
                      amount: taxAmount,
                      currency: invoice.currency,
                    ), // Hardcoded label for UI match
                    const SizedBox(height: 12),
                    _SummaryRow(
                      label: 'Discount',
                      amount: discountAmount,
                      currency: invoice.currency,
                      isDiscount: true,
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Divider(height: 1, color: AppColors.divider),
                    ),
                    _SummaryRow(
                      label: 'Total',
                      amount: totalAmount,
                      currency: invoice.currency,
                      isTotal: true,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: InvoicerButton(
                      label: 'Mark as Paid',
                      icon: const Icon(Icons.check_circle_rounded, size: 18),
                      isSecondary: true,
                      onPressed: () async {
                        final updatedInvoice = invoice.copyWith(
                          status: InvoiceStatus.paid,
                        );
                        await context.read<InvoiceProvider>().saveInvoice(
                          updatedInvoice,
                        );
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Invoice marked as paid'),
                              backgroundColor: AppColors.success,
                              duration: Duration(seconds: 2),
                            ),
                          );
                          Navigator.pop(context);
                        }
                      },
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: InvoicerButton(
                      label: 'Send Invoice',
                      icon: const Icon(Icons.send_rounded, size: 18),
                      // isSecondary: false (default primary)
                      onPressed: () async {
                        await PdfService().previewPdf(invoice);
                      },
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ],
              ),

              if (invoice.notes != null && invoice.notes!.isNotEmpty) ...[
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.divider.withOpacity(0.5),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Note:',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: AppTypography.label,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        invoice.notes ?? '',
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: AppTypography.label,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  final InvoiceStatus status;

  const _StatusPill({required this.status});

  @override
  Widget build(BuildContext context) {
    Color color;
    Color bgColor;
    String label;

    switch (status) {
      case InvoiceStatus.paid:
        color = AppColors.success;
        bgColor = AppColors.successLight;
        label = 'Paid';
        break;
      case InvoiceStatus.overdue:
        color = AppColors.danger;
        bgColor = AppColors.dangerLight;
        label = 'Overdue';
        break;
      default:
        color = Colors.orange;
        bgColor = Colors.orange.shade50;
        label = 'Pending';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w700,
              fontSize: AppTypography.label,
            ),
          ),
        ],
      ),
    );
  }
}

class _DateCard extends StatelessWidget {
  final String label;
  final DateTime date;

  const _DateCard({required this.label, required this.date});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider.withOpacity(0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: AppTypography.tiny,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            DateFormat('MMM d, yyyy').format(date),
            style: const TextStyle(
              fontSize: AppTypography.body, // Slightly larger
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _LineItemRow extends StatelessWidget {
  final InvoiceItem item;
  final String currency;

  const _LineItemRow({required this.item, required this.currency});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.divider)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.description,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: AppTypography.body,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${NumberFormat.compact().format(item.quantity)} hrs @ ${NumberFormat.simpleCurrency(name: currency).format(item.unitPrice)}/hr',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: AppTypography.label,
                  ),
                ),
              ],
            ),
          ),
          Text(
            NumberFormat.simpleCurrency(name: currency).format(item.total),
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: AppTypography.body,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final double amount;
  final String currency;
  final bool isTotal;
  final bool isDiscount;

  const _SummaryRow({
    required this.label,
    required this.amount,
    required this.currency,
    this.isTotal = false,
    this.isDiscount = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: isTotal ? AppColors.textPrimary : AppColors.textSecondary,
            fontSize: isTotal
                ? AppTypography.header
                : AppTypography.body, // Using header for Total label
            fontWeight: isTotal
                ? FontWeight.w900
                : FontWeight.w500, // Extra bold for total
          ),
        ),
        Text(
          NumberFormat.simpleCurrency(name: currency).format(amount),
          style: TextStyle(
            color: isDiscount ? AppColors.textSecondary : AppColors.textPrimary,
            fontSize: isTotal
                ? AppTypography.header
                : AppTypography.body, // Match size
            fontWeight: isTotal ? FontWeight.w900 : FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
