import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../domain/entities/invoice.dart';
import '../../../domain/entities/client.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/design_tokens.dart';
import '../../../core/services/ocr_service.dart';
import '../../providers/invoice_provider.dart';
import '../../widgets/common/invoicer_widgets.dart';

class SelectClientPage extends StatefulWidget {
  final Client? initialClient;
  final Function(Client) onNext;
  final Function(Invoice) onAiDraft;

  const SelectClientPage({
    super.key,
    this.initialClient,
    required this.onNext,
    required this.onAiDraft,
  });

  @override
  State<SelectClientPage> createState() => _SelectClientPageState();
}

class _SelectClientPageState extends State<SelectClientPage> {
  Client? _selectedClient;
  final OcrService _ocrService = OcrService();

  @override
  void initState() {
    super.initState();
    _selectedClient = widget.initialClient;
  }

  @override
  void dispose() {
    _ocrService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('New Invoice'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        titleTextStyle: const TextStyle(
          fontSize: AppTypography.header,
          fontWeight: FontWeight.w800,
          color: AppColors.textPrimary,
        ),
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, size: 22),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Who is this invoice for?',
                  style: TextStyle(
                    fontSize: AppTypography.display,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -1,
                    color: AppColors.textPrimary,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 24),
                // AI Action Button
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: _createWithAi,
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 20,
                        horizontal: 16,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.2),
                            blurRadius: 16,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.auto_awesome_rounded,
                            color: Colors.black,
                            size: 24,
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            'Magic AI Scan',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w900,
                              fontSize: AppTypography.header,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    const Expanded(child: Divider(color: AppColors.divider)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'OR',
                        style: TextStyle(
                          color: AppColors.textSecondary.withOpacity(0.6),
                          fontWeight: FontWeight.w800,
                          fontSize: 10,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                    const Expanded(child: Divider(color: AppColors.divider)),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: _HeaderActionCard(
                        icon: Icons.add_rounded,
                        label: 'New Client',
                        onTap: _showAddClientDialog,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _HeaderActionCard(
                        icon: Icons.camera_alt_rounded,
                        label: 'Scan Card',
                        onTap: _scanBusinessCard,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                if (_selectedClient != null) ...[
                  const Text(
                    'SELECTED CLIENT',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: AppColors.textSecondary,
                      fontSize: AppTypography.tiny,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.primary, width: 2),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.person_rounded,
                              color: AppColors.textPrimary,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _selectedClient!.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: AppTypography.body,
                                    color: AppColors.textPrimary,
                                    letterSpacing: -0.3,
                                  ),
                                ),
                                if (_selectedClient!.email != null) ...[
                                  const SizedBox(height: 2),
                                  Text(
                                    _selectedClient!.email!,
                                    style: TextStyle(
                                      fontSize: AppTypography.label,
                                      color: AppColors.textSecondary,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.check_circle_rounded,
                            color: AppColors.success,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                const Spacer(),
                InvoicerButton(
                  label: 'Next: Items & Services',
                  onPressed: _selectedClient == null
                      ? null
                      : () => widget.onNext(_selectedClient!),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showAddClientDialog() async {
    final nameController = TextEditingController();
    final emailController = TextEditingController();

    final result = await showDialog<Client>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('New Client'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Name'),
              autofocus: true,
            ),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: 'Email'),
              keyboardType: TextInputType.emailAddress,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.isNotEmpty) {
                Navigator.pop(
                  context,
                  Client(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    name: nameController.text,
                    email: emailController.text,
                  ),
                );
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );

    if (result != null) {
      setState(() => _selectedClient = result);
    }
  }

  void _scanBusinessCard() async {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Scanning...')));
    try {
      final info = await _ocrService.extractClientInfo();
      if (info.isNotEmpty && info['name']!.isNotEmpty) {
        setState(() {
          _selectedClient = Client(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            name: info['name']!,
            email: info['email'],
          );
        });
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Client scanned successfully!')),
          );
        }
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not detect client info.')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error scanning: $e')));
      }
    }
  }

  void _createWithAi() async {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Starting AI extraction...')));
    try {
      // 1. Extract raw text locally
      final rawText = await _ocrService.recognizeText();
      if (rawText == null || rawText.isEmpty) return;

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Analyzing layout with n8n...')),
        );
      }

      // 2. Send to n8n via Provider
      final invoice = await context.read<InvoiceProvider>().createInvoiceFromAi(
        rawText,
      );

      // 3. User Review (Trust but verify)
      if (mounted) {
        // Here we could navigate to a verification page,
        // but for now we'll just populate the flow.
        setState(() {
          _selectedClient = invoice.client;
          // Note: In a real app, we'd pass the whole invoice draft back to the flow state
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('AI extraction complete! Please verify.'),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('AI Error: $e')));
      }
    }
  }
}

class _HeaderActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _HeaderActionCard({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDesignTokens.radiusLg),
        child: Container(
          padding: const EdgeInsets.symmetric(
            vertical: AppSpacing.lg,
            horizontal: AppSpacing.md,
          ),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppDesignTokens.radiusLg),
            border: Border.all(color: AppColors.divider, width: 1),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.sm),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: AppColors.textPrimary, size: 24),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                  letterSpacing: -0.2,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
