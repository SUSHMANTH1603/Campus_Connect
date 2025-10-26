class FeeDetails {
  final double totalFees;
  final double amountPaid;
  final List<Transaction> transactions;

  FeeDetails({
    required this.totalFees,
    required this.amountPaid,
    required this.transactions,
  });

  // A helper getter to calculate the balance
  double get balance => totalFees - amountPaid;
}

enum TransactionStatus { successful, failed, pending }

class Transaction {
  final String id;
  final double amount;
  final DateTime date;
  final TransactionStatus status;

  Transaction({
    required this.id,
    required this.amount,
    required this.date,
    required this.status,
  });
}

