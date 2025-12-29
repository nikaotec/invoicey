import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../../domain/entities/invoice.dart';

class PdfService {
  Future<Uint8List> generateInvoicePdf(
    Invoice invoice, {
    bool isPro = false,
  }) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Stack(
            children: [
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  // Minimal Accent bar
                  pw.Container(
                    height: 8,
                    width: double.infinity,
                    color: PdfColor.fromHex('D0FF14'),
                  ),
                  pw.SizedBox(height: 40),
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            'INVOICE',
                            style: pw.TextStyle(
                              fontSize: 32,
                              fontWeight: pw.FontWeight.bold,
                              letterSpacing: -1.0,
                            ),
                          ),
                          pw.Text(
                            '#${invoice.invoiceNumber}',
                            style: const pw.TextStyle(color: PdfColors.grey700),
                          ),
                        ],
                      ),
                      pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.end,
                        children: [
                          pw.Text(
                            'Date: ${invoice.date.day}/${invoice.date.month}/${invoice.date.year}',
                            style: const pw.TextStyle(fontSize: 10),
                          ),
                          pw.Text(
                            'Due: ${invoice.dueDate.day}/${invoice.dueDate.month}/${invoice.dueDate.year}',
                            style: const pw.TextStyle(fontSize: 10),
                          ),
                        ],
                      ),
                    ],
                  ),
                  pw.SizedBox(height: 60),
                  pw.Text(
                    'BILL TO',
                    style: pw.TextStyle(
                      color: PdfColors.grey600,
                      fontSize: 10,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.SizedBox(height: 8),
                  pw.Text(
                    invoice.client.name,
                    style: pw.TextStyle(
                      fontSize: 14,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  if (invoice.client.email != null)
                    pw.Text(invoice.client.email!),
                  pw.SizedBox(height: 60),

                  // Modern Table (Minimalist)
                  pw.Table(
                    children: [
                      pw.TableRow(
                        decoration: const pw.BoxDecoration(
                          border: pw.Border(
                            bottom: pw.BorderSide(
                              color: PdfColors.grey300,
                              width: 1,
                            ),
                          ),
                        ),
                        children: [
                          _tableCell('Description', isHeader: true),
                          _tableCell('Qty', isHeader: true),
                          _tableCell('Price', isHeader: true),
                          _tableCell('Total', isHeader: true, alignRight: true),
                        ],
                      ),
                      ...invoice.items.map(
                        (item) => pw.TableRow(
                          children: [
                            _tableCell(item.description),
                            _tableCell(item.quantity.toString()),
                            _tableCell(
                              '\$${item.unitPrice.toStringAsFixed(2)}',
                            ),
                            _tableCell(
                              '\$${item.total.toStringAsFixed(2)}',
                              alignRight: true,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  pw.Spacer(),
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.end,
                    children: [
                      pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.end,
                        children: [
                          pw.Text(
                            'TOTAL',
                            style: pw.TextStyle(
                              color: PdfColors.grey600,
                              fontSize: 10,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                          pw.SizedBox(height: 4),
                          pw.Text(
                            '\$${invoice.total.toStringAsFixed(2)}',
                            style: pw.TextStyle(
                              fontSize: 24,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  if (invoice.notes != null && invoice.notes!.isNotEmpty) ...[
                    pw.SizedBox(height: 40),
                    pw.Text(
                      'Notes',
                      style: pw.TextStyle(
                        fontSize: 10,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 4),
                    pw.Text(
                      invoice.notes!,
                      style: const pw.TextStyle(fontSize: 10),
                    ),
                  ],
                ],
              ),
              if (!isPro)
                pw.Positioned(
                  bottom: -20,
                  right: -10,
                  child: pw.Transform.rotate(
                    angle: 0.1,
                    child: pw.Text(
                      'FREE VERSION - UPGRADE AT INVOICEY.APP',
                      style: pw.TextStyle(
                        color: PdfColors.grey400,
                        fontSize: 8,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );

    return pdf.save();
  }

  pw.Widget _tableCell(
    String text, {
    bool isHeader = false,
    bool alignRight = false,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      child: pw.Align(
        alignment: alignRight
            ? pw.Alignment.centerRight
            : pw.Alignment.centerLeft,
        child: pw.Text(
          text,
          style: pw.TextStyle(
            fontWeight: isHeader ? pw.FontWeight.bold : pw.FontWeight.normal,
            fontSize: isHeader ? 10 : 11,
            color: isHeader ? PdfColors.grey700 : PdfColors.black,
          ),
        ),
      ),
    );
  }

  Future<void> previewPdf(Invoice invoice, {bool isPro = false}) async {
    final pdfBytes = await generateInvoicePdf(invoice, isPro: isPro);
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdfBytes,
    );
  }
}
