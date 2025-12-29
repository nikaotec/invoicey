import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../../../domain/entities/invoice.dart';
import '../../../domain/entities/client.dart';
import '../../../domain/entities/invoice_item.dart';
import '../../providers/invoice_provider.dart';
import '../clients_page.dart'; // Import ClientsPage
import 'add_items_page.dart';
import 'summary_page.dart';
import 'preview_page.dart';
import 'ai_draft_verification_page.dart';

class CreateInvoiceFlow extends StatefulWidget {
  const CreateInvoiceFlow({super.key});

  @override
  State<CreateInvoiceFlow> createState() => _CreateInvoiceFlowState();
}

class _CreateInvoiceFlowState extends State<CreateInvoiceFlow> {
  int _currentStep = 1; // Start at Add Items (Step 1)

  Client? _selectedClient;
  List<InvoiceItem> _items = [];
  String _currency = 'USD';
  String _notes = '';
  Invoice? _draftInvoice;
  bool _isAiFlow = false;

  void _nextStep() {
    setState(() => _currentStep++);
  }

  void _previousStep() {
    setState(() => _currentStep--);
  }

  @override
  Widget build(BuildContext context) {
    switch (_currentStep) {
      case 0:
        return ClientsPage(
          onClientSelected: (client) {
            setState(() {
              _selectedClient = client;
              _currentStep = 1; // Go to Add Items
            });
          },
        );
      case 1:
        return AddItemsPage(
          client: _selectedClient,
          initialItems: _items,
          onNext: (items) {
            setState(() {
              _items = items;
              _currentStep = 2; // Summary Page
            });
          },
          onBack: _previousStep,
          onEditClient: () {
            setState(() => _currentStep = 0); // Go to Select Client
          },
        );
      case 2:
        return SummaryPage(
          items: _items,
          initialCurrency: _currency,
          initialNotes: _notes,
          onNext: (currency, notes) {
            setState(() {
              _currency = currency;
              _notes = notes;
            });
            _nextStep();
          },
          onBack: _previousStep,
        );
      case 3:
        final invoice = Invoice(
          id: const Uuid().v4(),
          invoiceNumber: 'INV-${DateTime.now().millisecondsSinceEpoch}',
          client: _selectedClient!,
          items: _items,
          status: InvoiceStatus.draft,
          date: DateTime.now(),
          dueDate: DateTime.now().add(const Duration(days: 7)),
          currency: _currency,
          notes: _notes,
        );
        return PreviewPage(
          invoice: invoice,
          onSend: () async {
            await context.read<InvoiceProvider>().saveInvoice(invoice);
            if (mounted) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Invoice saved successfully!')),
              );
            }
          },
          onBack: _previousStep,
        );
      default:
        if (_isAiFlow && _draftInvoice != null) {
          return AiDraftVerificationPage(
            draftInvoice: _draftInvoice!,
            onConfirm: (confirmedInvoice) {
              setState(() {
                _selectedClient = confirmedInvoice.client;
                _items = confirmedInvoice.items;
                _currency = confirmedInvoice.currency;
                _notes = confirmedInvoice.notes ?? '';
                _isAiFlow = false;
                _currentStep = 3; // Go straight to preview
              });
            },
          );
        }
        return const Center(child: Text('Unknown step'));
    }
  }
}
