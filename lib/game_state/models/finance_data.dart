import 'package:freezed_annotation/freezed_annotation.dart';

part 'finance_data.freezed.dart';
part 'finance_data.g.dart';

/// Finance data for the player.
@freezed
class FinanceData with _$FinanceData {
  /// Constructor.
  const factory FinanceData({
    required Map<String, int> bankBalances,
    required Map<String, LoanData> activeLoans,
    int? insuranceAmount,
    String? insurerSystemId,
    required int premiumPerDay,
    required Map<String, int> lotteryTickets,
  }) = _FinanceData;

  /// Json deserialization.
  factory FinanceData.fromJson(Map<String, dynamic> json) =>
      _$FinanceDataFromJson(json);
}

/// Represents an active loan.
@freezed
class LoanData with _$LoanData {
  /// Constructor.
  const factory LoanData({
    required int principal,
    required double interestRate,
    required int takenOnDay,
    int? dueDateDay,
  }) = _LoanData;

  /// Json deserialization.
  factory LoanData.fromJson(Map<String, dynamic> json) =>
      _$LoanDataFromJson(json);
}
