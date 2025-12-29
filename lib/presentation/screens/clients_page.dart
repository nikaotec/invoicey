import 'package:flutter/material.dart';
import '../../domain/entities/client.dart';
import '../../core/constants/app_constants.dart';
import '../widgets/common/invoicer_widgets.dart';

class ClientsPage extends StatefulWidget {
  final Function(Client)? onClientSelected;

  const ClientsPage({super.key, this.onClientSelected});

  @override
  State<ClientsPage> createState() => _ClientsPageState();
}

class _ClientsPageState extends State<ClientsPage> {
  final TextEditingController _searchController = TextEditingController();
  // Mock data for now, would usually come from a provider/repository
  final List<Client> _clients = [
    Client(id: '1', name: 'Acme Corp', email: 'contact@acme.com'),
    Client(id: '2', name: 'Jane Doe Designs', email: 'jane@designs.com'),
    Client(id: '3', name: 'StartUp Inc.', email: 'founders@startup.com'),
    Client(id: '4', name: 'Apex Solutions', email: 'info@apex.com'),
    Client(id: '5', name: 'Bright Bakery', email: 'orders@bright.com'),
    Client(id: '6', name: 'Global Consulting', email: 'global@consulting.com'),
  ];

  bool get isSelectionMode => widget.onClientSelected != null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildSearchBar(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: [
                  const SizedBox(height: 24),
                  if (_clients.isEmpty)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(32.0),
                        child: Text('No clients found'),
                      ),
                    )
                  else ...[
                    _buildSectionHeader('ALL CLIENTS'),
                    const SizedBox(height: 12),
                    ..._clients.map(
                      (client) => _buildClientItem(
                        client: client,
                        details: client.email ?? 'No email',
                        initials: client.name.substring(0, 2).toUpperCase(),
                      ),
                    ),
                    const SizedBox(height: 80), // Space for FAB-like button
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: InvoicerButton(
          label: 'Add New Client',
          icon: const Icon(Icons.add_rounded, color: Colors.black),
          backgroundColor: const Color(0xFF22C55E), // Vibrant green from image
          textColor: Colors.black,
          onPressed: _showAddClientDialog,
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 20, 12, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Clients',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w900,
              color: AppColors.textPrimary,
              letterSpacing: -1,
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            child: const Icon(
              Icons.filter_list_rounded,
              color: Color(0xFF22C55E), // Green filter icon from image
              size: 28,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFF3F4F6),
          borderRadius: BorderRadius.circular(12),
        ),
        child: TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: 'Search name or company...',
            hintStyle: TextStyle(
              color: AppColors.textSecondary.withOpacity(0.5),
              fontSize: 16,
            ),
            prefixIcon: Icon(
              Icons.search_rounded,
              color: AppColors.textSecondary.withOpacity(0.4),
            ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 12),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w800,
        color: AppColors.textSecondary.withOpacity(0.5),
        letterSpacing: 1,
      ),
    );
  }

  Widget _buildClientItem({
    required Client client,
    required String details,
    String? time,
    String? initials,
    Color? initialsBg,
    Color? initialsColor,
    String? imageUrl,
    bool hasStatus = false,
  }) {
    return InkWell(
      onTap: () {
        if (isSelectionMode) {
          widget.onClientSelected!(client);
        }
      },
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            _buildAvatar(
              initials: initials,
              initialsBg: initialsBg,
              initialsColor: initialsColor,
              imageUrl: imageUrl,
              hasStatus: hasStatus,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        client.name,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                          color: AppColors.textPrimary,
                          letterSpacing: -0.2,
                        ),
                      ),
                      if (time != null)
                        Text(
                          time,
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary.withOpacity(0.5),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    details,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary.withOpacity(0.6),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.chevron_right_rounded,
              color: AppColors.textSecondary.withOpacity(0.2),
              size: 24,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar({
    String? initials,
    Color? initialsBg,
    Color? initialsColor,
    String? imageUrl,
    bool hasStatus = false,
  }) {
    return Stack(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: initialsBg ?? const Color(0xFFF3F4F6),
            shape: BoxShape.circle,
            image: imageUrl != null
                ? DecorationImage(
                    image: NetworkImage(imageUrl),
                    fit: BoxFit.cover,
                  )
                : null,
          ),
          alignment: Alignment.center,
          child: imageUrl == null
              ? Text(
                  initials ?? '',
                  style: TextStyle(
                    color: initialsColor ?? AppColors.textPrimary,
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                  ),
                )
              : null,
        ),
        if (hasStatus)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: const Color(0xFF22C55E),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
          ),
      ],
    );
  }

  void _showAddClientDialog() async {
    final nameController = TextEditingController();
    final emailController = TextEditingController();

    await showDialog(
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
                final newClient = Client(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  name: nameController.text,
                  email: emailController.text,
                );
                setState(() {
                  _clients.insert(0, newClient);
                });
                Navigator.pop(context);
                if (isSelectionMode) {
                  widget.onClientSelected!(newClient);
                }
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}
