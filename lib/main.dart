import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:firebase_core/firebase_core.dart';

import 'core/theme/app_theme.dart';
import 'core/constants/app_constants.dart';
import 'core/localization/app_localizations.dart';
import 'data/local/database_helper.dart';
import 'data/repositories/invoice_repository_impl.dart';
import 'data/repositories/client_repository_impl.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'data/ai/n8n_ocr_datasource.dart';
import 'data/repositories/ai_extraction_repository_impl.dart';
import 'domain/usecases/create_invoice_from_ai.dart';
import 'presentation/providers/invoice_provider.dart';
import 'presentation/providers/auth_provider.dart';
import 'presentation/widgets/auth_gate.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase with fallback for missing config
  try {
    await Firebase.initializeApp();
  } catch (e) {
    debugPrint('Firebase initialization failed: $e');
  }

  // Initialize Database and Repositories
  final dbHelper = DatabaseHelper.instance;
  final invoiceRepository = InvoiceRepositoryImpl(dbHelper);
  final clientRepository = ClientRepositoryImpl(dbHelper);
  final authRepository = AuthRepositoryImpl();

  // AI Orchestration
  final n8nDataSource = N8nOcrDataSource();
  final aiRepository = AiExtractionRepositoryImpl(n8nDataSource);
  final createInvoiceFromAi = CreateInvoiceFromAi(aiRepository);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => AuthProvider(authRepository),
        ),
        ChangeNotifierProvider(
          create: (context) => InvoiceProvider(
            invoiceRepository: invoiceRepository,
            clientRepository: clientRepository,
            createInvoiceFromAiUseCase: createInvoiceFromAi,
          )..loadInvoices(),
        ),
      ],
      child: const InvoiceyApp(),
    ),
  );
}

class InvoiceyApp extends StatelessWidget {
  const InvoiceyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en'), Locale('es'), Locale('pt')],
      home: const AuthGate(),
    );
  }
}
