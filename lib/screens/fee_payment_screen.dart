import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/fee_details.dart';
import '../utils/app_colors.dart';
import '../widgets/animated_list_item.dart';

class FeePaymentScreen extends StatelessWidget {
  const FeePaymentScreen({super.key});

  static final FeeDetails feeData = FeeDetails(
    totalFees: 85000.00,
    amountPaid: 45000.00,
    transactions: [
      Transaction(id: 'TXN1001', amount: 25000.00, date: DateTime(2025, 8, 20), status: TransactionStatus.successful),
      Transaction(id: 'TXN1002', amount: 20000.00, date: DateTime(2025, 9, 22), status: TransactionStatus.successful),
      Transaction(id: 'TXN1003', amount: 500.00, date: DateTime(2025, 9, 15), status: TransactionStatus.failed),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fee Payment'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _FeeSummaryCard(details: feeData),
            const SizedBox(height: 24),
            Text(
              'Transaction History',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: feeData.transactions.length,
              itemBuilder: (context, index) {
                return AnimatedListItem(
                  index: index,
                  child: _TransactionListItem(transaction: feeData.transactions[index]),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _FeeSummaryCard extends StatelessWidget {
  final FeeDetails details;
  const _FeeSummaryCard({required this.details});

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(locale: 'en_IN', symbol: '₹');

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            _buildFeeRow(context, 'Total Fees', currencyFormat.format(details.totalFees)),
            const Divider(height: 24),
            _buildFeeRow(context, 'Amount Paid', currencyFormat.format(details.amountPaid), color: AppColors.contentColorGreen),
            const Divider(height: 24),
            _buildFeeRow(context, 'Balance Due', currencyFormat.format(details.balance), color: AppColors.contentColorRed),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.payment),
              label: const Text('PAY BALANCE'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeeRow(BuildContext context, String title, String amount, {Color? color}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: Theme.of(context).textTheme.bodyLarge),
        Text(
          amount,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: color ?? Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}

class _TransactionListItem extends StatelessWidget {
  final Transaction transaction;
  const _TransactionListItem({required this.transaction});

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(locale: 'en_IN', symbol: '₹');

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 1,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _getStatusColor(transaction.status).withOpacity(0.1),
          child: Icon(_getStatusIcon(transaction.status), color: _getStatusColor(transaction.status)),
        ),
        title: Text(
          'Transaction #${transaction.id}',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(DateFormat.yMMMd().format(transaction.date)),
        trailing: Text(
          currencyFormat.format(transaction.amount),
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: _getStatusColor(transaction.status)),
        ),
      ),
    );
  }

  IconData _getStatusIcon(TransactionStatus status) {
    switch (status) {
      case TransactionStatus.successful: return Icons.check_circle;
      case TransactionStatus.failed: return Icons.cancel;
      case TransactionStatus.pending: return Icons.hourglass_top;
    }
  }

  Color _getStatusColor(TransactionStatus status) {
    switch (status) {
      case TransactionStatus.successful: return AppColors.contentColorGreen;
      case TransactionStatus.failed: return AppColors.contentColorRed;
      case TransactionStatus.pending: return AppColors.contentColorOrange;
    }
  }
}

