import '../entities/invoice.dart';
import '../repositories/invoice_repository.dart';

class GetInvoicesUseCase {
  final InvoiceRepository repository;

  GetInvoicesUseCase(this.repository);

  Future<List<Invoice>> execute() {
    return repository.getInvoices();
  }
}

class SaveInvoiceUseCase {
  final InvoiceRepository repository;

  SaveInvoiceUseCase(this.repository);

  Future<void> execute(Invoice invoice) {
    return repository.saveInvoice(invoice);
  }
}
