// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Invoicey';

  @override
  String get tagline => 'Faturas, orçamentos e recibos em segundos.';

  @override
  String get dashboard => 'Painel';

  @override
  String get newInvoice => 'Nova Fatura';

  @override
  String get noInvoices => 'Ainda não há faturas';

  @override
  String get createFirstInvoice =>
      'Crie sua primeira fatura profissional em segundos.';

  @override
  String get client => 'Cliente';

  @override
  String get items => 'Itens';

  @override
  String get totals => 'Totais';

  @override
  String get preview => 'Visualizar';

  @override
  String get save => 'Salvar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get add => 'Adicionar';

  @override
  String get edit => 'Editar';

  @override
  String get delete => 'Excluir';

  @override
  String get selectClient => 'Selecionar Cliente';

  @override
  String get newClient => 'Novo Cliente';

  @override
  String get clientName => 'Nome do Cliente';

  @override
  String get description => 'Descrição';

  @override
  String get quantity => 'Qtd';

  @override
  String get price => 'Preço';

  @override
  String get total => 'Total';

  @override
  String get issueDate => 'Data de emissão';

  @override
  String get dueDate => 'Data de vencimento';

  @override
  String get notes => 'Notas';

  @override
  String get currency => 'Moeda';

  @override
  String get send => 'Enviar';

  @override
  String get backupAndSync =>
      'Faça backup e sincronize suas faturas em todos os seus dispositivos.';
}
