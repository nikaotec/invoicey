import 'package:flutter/material.dart';
import '../../domain/entities/client.dart';
import '../../core/constants/app_constants.dart';

class ClientSelector extends StatelessWidget {
  final Client? selectedClient;
  final Function(Client) onClientSelected;

  const ClientSelector({
    super.key,
    this.selectedClient,
    required this.onClientSelected,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _showClientPicker(context),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.divider),
          borderRadius: BorderRadius.circular(AppSpacing.borderRadius),
          color: AppColors.surface,
        ),
        child: Row(
          children: [
            const Icon(Icons.business_outlined, color: AppColors.primary),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                selectedClient?.name ?? 'Select Client',
                style: TextStyle(
                  color: selectedClient == null
                      ? AppColors.textSecondary
                      : AppColors.textPrimary,
                  fontWeight: selectedClient == null
                      ? FontWeight.normal
                      : FontWeight.w600,
                ),
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }

  void _showClientPicker(BuildContext context) async {
    final controller = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('New Client'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: 'Client Name'),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text('Add'),
          ),
        ],
      ),
    );

    if (name != null && name.isNotEmpty) {
      final client = Client(
        id: DateTime.now().millisecond.toString(),
        name: name,
      );
      onClientSelected(client);
    }
  }
}
