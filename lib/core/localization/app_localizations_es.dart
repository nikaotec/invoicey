// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Invoicey';

  @override
  String get tagline => 'Facturas, presupuestos y recibos en segundos.';

  @override
  String get dashboard => 'Panel';

  @override
  String get newInvoice => 'Nueva Factura';

  @override
  String get noInvoices => 'Aún no hay facturas';

  @override
  String get createFirstInvoice =>
      'Crea tu primera factura profesional en segundos.';

  @override
  String get client => 'Cliente';

  @override
  String get items => 'Artículos';

  @override
  String get totals => 'Totales';

  @override
  String get preview => 'Vista previa';

  @override
  String get save => 'Guardar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get add => 'Agregar';

  @override
  String get edit => 'Editar';

  @override
  String get delete => 'Eliminar';

  @override
  String get selectClient => 'Seleccionar Cliente';

  @override
  String get newClient => 'Nuevo Cliente';

  @override
  String get clientName => 'Nombre del Cliente';

  @override
  String get description => 'Descripción';

  @override
  String get quantity => 'Cant.';

  @override
  String get price => 'Precio';

  @override
  String get total => 'Total';

  @override
  String get issueDate => 'Fecha de emisión';

  @override
  String get dueDate => 'Fecha de vencimiento';

  @override
  String get notes => 'Notas';

  @override
  String get currency => 'Moneda';

  @override
  String get send => 'Enviar';

  @override
  String get backupAndSync =>
      'Realiza copias de seguridad y sincroniza tus facturas en todos tus dispositivos.';
}
