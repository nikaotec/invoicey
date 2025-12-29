import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../core/constants/app_constants.dart';
import '../providers/invoice_provider.dart';
import 'create_invoice/create_invoice_flow.dart';
import '../../domain/entities/invoice.dart';
import '../widgets/common/invoicer_widgets.dart';

import '../widgets/common/draggable_ai_button.dart';
import '../widgets/common/ai_options_bottom_sheet.dart';
import 'clients_page.dart';
import 'settings_page.dart';
import 'invoice_detail_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _currentIndex = 0;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      const _DashboardHome(),
      const Center(child: Text('Invoices Page')), // Placeholder
      const ClientsPage(),
      const SettingsPage(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: _pages[_currentIndex],
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.only(top: 50, left: 12, right: 12, bottom: 20),
      sliver: SliverToBoxAdapter(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Invoices',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w900,
                        fontSize: AppTypography.display,
                        letterSpacing: -1,
                        height: 1,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Freelance Workspace',
                      style: TextStyle(
                        color: AppColors.textSecondary.withOpacity(0.8),
                        fontWeight: FontWeight.w500,
                        fontSize: AppTypography.label,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.divider),
                      ),
                      child: const Icon(
                        Icons.filter_list_rounded,
                        color: AppColors.textPrimary,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 10),
                    InvoicerButton(
                      label: 'New',
                      icon: const Icon(
                        Icons.add_rounded,
                        size: 18,
                        color: Colors.black,
                      ),
                      fullWidth: false,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CreateInvoiceFlow(),
                          ),
                        ).then(
                          (_) => context.read<InvoiceProvider>().loadInvoices(),
                        );
                      },
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      fontSize: AppTypography.label,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummary(InvoiceProvider provider) {
    final totalDue = provider.invoices
        .where((inv) => inv.status != InvoiceStatus.paid)
        .fold<double>(0, (sum, inv) => sum + inv.total);

    final overdueAmount = provider.invoices
        .where((inv) => inv.status == InvoiceStatus.overdue)
        .fold<double>(0, (sum, inv) => sum + inv.total);

    final overdueCount = provider.invoices
        .where((inv) => inv.status == InvoiceStatus.overdue)
        .length;

    return SliverToBoxAdapter(
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            _SummaryCard(
              label: 'TOTAL DUE',
              amount: NumberFormat.simpleCurrency(
                decimalDigits: 0,
              ).format(totalDue),
              trend: '+12%',
              icon: Icons.account_balance_wallet_rounded,
              iconColor: Colors.blue,
              iconBg: Colors.blue.withOpacity(0.1),
            ),
            const SizedBox(width: 12),
            _SummaryCard(
              label: 'OVERDUE',
              amount: NumberFormat.simpleCurrency(
                decimalDigits: 0,
              ).format(overdueAmount),
              subtitle: '$overdueCount invoices',
              icon: Icons.warning_rounded,
              iconColor: Colors.red,
              iconBg: Colors.red.withOpacity(0.1),
            ),
            const SizedBox(width: 12),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentHeader() {
    return const SliverPadding(
      padding: EdgeInsets.only(left: 12, right: 12, top: 24, bottom: 12),
      sliver: SliverToBoxAdapter(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Recent',
              style: TextStyle(
                fontSize: AppTypography.header,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
              ),
            ),
            Text(
              'View All',
              style: TextStyle(
                fontSize: AppTypography.label,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, InvoiceProvider provider) {
    if (provider.isLoading && provider.invoices.isEmpty) {
      return const SliverFillRemaining(
        child: Center(child: CircularProgressIndicator(color: Colors.black)),
      );
    }

    if (provider.invoices.isEmpty) {
      return SliverFillRemaining(child: _buildEmptyState(context));
    }

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate((context, index) {
          final invoice = provider.invoices[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _InvoiceCard(invoice: invoice),
          );
        }, childCount: provider.invoices.length),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.receipt_long_outlined,
            size: 56,
            color: AppColors.textSecondary.withOpacity(0.2),
          ),
          const SizedBox(height: 16),
          const Text(
            'No invoices yet',
            style: TextStyle(
              fontSize: AppTypography.header,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Create your first professional invoice in seconds.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: AppTypography.body,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.divider)),
      ),
      child: BottomNavigationBar(
        elevation: 0,
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textSecondary.withOpacity(0.5),
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: AppTypography.tiny,
        ),
        unselectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: AppTypography.tiny,
        ),
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home_filled, size: 22),
            label: 'Home',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_rounded, size: 22),
            label: 'Invoices',
          ),
          BottomNavigationBarItem(
            icon: Stack(
              children: [
                const Icon(Icons.people_alt_rounded, size: 22),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(
                      color: Color(0xFF22C55E),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
            label: 'Clients',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.settings_rounded, size: 22),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

class _DashboardHome extends StatelessWidget {
  const _DashboardHome();

  @override
  Widget build(BuildContext context) {
    // Accessing the state methods via context or refactoring them to static/helper functions
    // For now, I'll move the methods into _DashboardHome or keep them in _DashboardPageState
    // and use a global key if needed, but let's just move them to _DashboardHome for cleaner code.
    final state = context.findAncestorStateOfType<_DashboardPageState>()!;

    return Consumer<InvoiceProvider>(
      builder: (context, provider, child) {
        return Stack(
          children: [
            RefreshIndicator(
              onRefresh: () => provider.loadInvoices(),
              color: Colors.black,
              backgroundColor: AppColors.primary,
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  state._buildAppBar(context),
                  state._buildSummary(provider),
                  state._buildRecentHeader(),
                  state._buildBody(context, provider),
                ],
              ),
            ),
            DraggableAiButton(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  backgroundColor: Colors.transparent,
                  isScrollControlled: true,
                  builder: (context) => const AiOptionsBottomSheet(),
                );
              },
            ),
          ],
        );
      },
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String label;
  final String amount;
  final String? trend;
  final String? subtitle;
  final IconData icon;
  final Color iconColor;
  final Color iconBg;

  const _SummaryCard({
    required this.label,
    required this.amount,
    this.trend,
    this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.iconBg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 154,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.divider.withOpacity(0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Icon(icon, color: iconColor, size: 14),
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  color: AppColors.textSecondary.withOpacity(0.7),
                  fontSize: AppTypography.tiny,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            amount,
            style: const TextStyle(
              fontSize: AppTypography.title,
              fontWeight: FontWeight.w900,
              color: AppColors.textPrimary,
              letterSpacing: -1,
            ),
          ),
          if (trend != null) ...[
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(
                  Icons.trending_up,
                  color: AppColors.success,
                  size: 10,
                ),
                const SizedBox(width: 4),
                Text(
                  trend!,
                  style: const TextStyle(
                    color: AppColors.success,
                    fontSize: AppTypography.tiny,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ] else if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle!,
              style: const TextStyle(
                color: AppColors.danger,
                fontSize: AppTypography.tiny,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _InvoiceCard extends StatelessWidget {
  final Invoice invoice;

  const _InvoiceCard({required this.invoice});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider.withOpacity(0.5)),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => InvoiceDetailPage(invoice: invoice),
              ),
            );
          },
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                _buildAvatar(),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        invoice.client.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: AppTypography.body,
                          color: AppColors.textPrimary,
                          letterSpacing: -0.2,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '#INV-${invoice.invoiceNumber} • ${DateFormat('MMM d').format(invoice.date)}',
                        style: TextStyle(
                          color: AppColors.textSecondary.withOpacity(0.7),
                          fontSize: AppTypography.label,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      NumberFormat.simpleCurrency().format(invoice.total),
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: AppTypography.body,
                        color: AppColors.textPrimary,
                        letterSpacing: -0.4,
                      ),
                    ),
                    const SizedBox(height: 6),
                    _StatusTag(status: invoice.status),
                  ],
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 18,
                  color: AppColors.textSecondary.withOpacity(0.3),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAvatar() {
    Color statusColor = AppColors.success;

    switch (invoice.status) {
      case InvoiceStatus.paid:
        statusColor = AppColors.success;
        break;
      case InvoiceStatus.overdue:
        statusColor = AppColors.danger;
        break;
      default:
        statusColor = AppColors.warning;
    }

    return Stack(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: invoice.client.name.hashCode.isEven
                ? const Color(0xFF4A6161)
                : const Color(0xFFE5E7EB),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            invoice.client.name.substring(0, 1).toUpperCase(),
            style: TextStyle(
              color: invoice.client.name.hashCode.isEven
                  ? Colors.white
                  : AppColors.textPrimary,
              fontWeight: FontWeight.w900,
              fontSize: AppTypography.header,
            ),
          ),
        ),
        Positioned(
          right: 0,
          bottom: 1,
          child: Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: statusColor,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}

class _StatusTag extends StatelessWidget {
  final InvoiceStatus status;

  const _StatusTag({required this.status});

  @override
  Widget build(BuildContext context) {
    Color color;
    Color bgColor;
    String label = status.name.toUpperCase();

    switch (status) {
      case InvoiceStatus.paid:
        color = AppColors.success;
        bgColor = AppColors.successLight;
        break;
      case InvoiceStatus.overdue:
        color = AppColors.danger;
        bgColor = AppColors.dangerLight;
        break;
      default:
        color = AppColors.warning;
        bgColor = AppColors.warningLight;
        label = 'PENDING';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 9,
          fontWeight: FontWeight.w900,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}
