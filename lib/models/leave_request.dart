class LeaveRequest {
  final String studentName;
  final String rollNo;
  final DateTime fromDate;
  final DateTime toDate;
  final String reason;

  LeaveRequest({
    required this.studentName,
    required this.rollNo,
    required this.fromDate,
    required this.toDate,
    required this.reason,
  });
}

