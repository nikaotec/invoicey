// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Invoicey';

  @override
  String get tagline => 'Invoices, quotes and receipts in seconds.';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get newInvoice => 'New Invoice';

  @override
  String get noInvoices => 'No invoices yet';

  @override
  String get createFirstInvoice =>
      'Create your first professional invoice in seconds.';

  @override
  String get client => 'Client';

  @override
  String get items => 'Items';

  @override
  String get totals => 'Totals';

  @override
  String get preview => 'Preview';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get add => 'Add';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get selectClient => 'Select Client';

  @override
  String get newClient => 'New Client';

  @override
  String get clientName => 'Client Name';

  @override
  String get description => 'Description';

  @override
  String get quantity => 'Qty';

  @override
  String get price => 'Price';

  @override
  String get total => 'Total';

  @override
  String get issueDate => 'Issue Date';

  @override
  String get dueDate => 'Due Date';

  @override
  String get notes => 'Notes';

  @override
  String get currency => 'Currency';

  @override
  String get send => 'Send';

  @override
  String get backupAndSync => 'Back up and sync your invoices across devices.';
}
