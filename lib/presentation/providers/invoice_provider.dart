import 'package:flutter/material.dart';
import '../../domain/entities/invoice.dart';
import '../../domain/entities/client.dart';
import '../../domain/repositories/invoice_repository.dart';
import '../../domain/repositories/client_repository.dart';
import '../../domain/usecases/create_invoice_from_ai.dart';

class InvoiceProvider extends ChangeNotifier {
  final InvoiceRepository invoiceRepository;
  final ClientRepository clientRepository;
  final CreateInvoiceFromAi createInvoiceFromAiUseCase;

  InvoiceProvider({
    required this.invoiceRepository,
    required this.clientRepository,
    required this.createInvoiceFromAiUseCase,
  });

  List<Invoice> _invoices = [];
  List<Client> _clients = [];
  bool _isLoading = false;

  List<Invoice> get invoices => _invoices;
  List<Client> get clients => _clients;
  bool get isLoading => _isLoading;

  Future<void> loadInvoices() async {
    _isLoading = true;
    notifyListeners();

    try {
      _invoices = await invoiceRepository.getInvoices();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadClients() async {
    _isLoading = true;
    notifyListeners();

    try {
      _clients = await clientRepository.getClients();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> saveInvoice(Invoice invoice) async {
    await invoiceRepository.saveInvoice(invoice);
    await loadInvoices();
  }

  Future<void> deleteInvoice(String id) async {
    await invoiceRepository.deleteInvoice(id);
    await loadInvoices();
  }

  Future<void> saveClient(Client client) async {
    await clientRepository.saveClient(client);
    await loadClients();
  }

  Future<Invoice> createInvoiceFromAi(String rawText) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await createInvoiceFromAiUseCase.execute(rawText);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
