import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/game_state.dart';
import '../models/game_message.dart';
import '../models/finance_data.dart';

/// Handles banking, loans, insurance, and lotteries.
mixin FinanceNotifier on StateNotifier<GameState?> {

  /// Deposits [amount] into the bank at [systemId].
  void depositToBank(String systemId, int amount) {
    if (state == null) return;
    final current = state!;
    if (current.player.credits < amount) return;

    final balances = Map<String, int>.from(current.finance.bankBalances);
    balances[systemId] = (balances[systemId] ?? 0) + amount;

    state = current.copyWith(
      finance: current.finance.copyWith(bankBalances: balances),
      player: current.player.copyWith(
        credits: current.player.credits - amount,
      ),
      messages: [
        ...current.messages,
        GameMessage(
          day: current.worldTime,
          text: 'Deposited $amount cr at $systemId bank.',
        ),
      ],
    );
  }

  /// Withdraws [amount] from the bank at [systemId].
  void withdrawFromBank(String systemId, int amount) {
    if (state == null) return;
    final current = state!;

    final balance = current.finance.bankBalances[systemId] ?? 0;
    if (balance < amount) return;

    final balances = Map<String, int>.from(current.finance.bankBalances);
    balances[systemId] = balance - amount;

    state = current.copyWith(
      finance: current.finance.copyWith(bankBalances: balances),
      player: current.player.copyWith(
        credits: current.player.credits + amount,
      ),
      messages: [
        ...current.messages,
        GameMessage(
          day: current.worldTime,
          text: 'Withdrew $amount cr from $systemId bank.',
        ),
      ],
    );
  }

  /// Takes a loan of [amount] at [systemId].
  void takeLoan(String systemId, int amount) {
    if (state == null) return;
    final current = state!;

    final loans = Map<String, LoanData>.from(current.finance.activeLoans);
    loans[systemId] = LoanData(
      principal: amount,
      interestRate: 0.001, // 0.1% per day
      takenOnDay: current.worldTime,
      dueDateDay: current.worldTime + 100,
    );

    state = current.copyWith(
      finance: current.finance.copyWith(activeLoans: loans),
      player: current.player.copyWith(
        credits: current.player.credits + amount,
      ),
      messages: [
        ...current.messages,
        GameMessage(
          day: current.worldTime,
          text: 'Took loan of $amount cr from $systemId.',
        ),
      ],
    );
  }

  /// Repays [amount] toward the loan at [systemId].
  void repayLoan(String systemId, int amount) {
    if (state == null) return;
    final current = state!;

    final loan = current.finance.activeLoans[systemId];
    if (loan == null) return;
    if (current.player.credits < amount) return;

    final loans = Map<String, LoanData>.from(current.finance.activeLoans);
    final remaining = loan.principal - amount;
    if (remaining <= 0) {
      loans.remove(systemId);
    } else {
      loans[systemId] = loan.copyWith(principal: remaining);
    }

    state = current.copyWith(
      finance: current.finance.copyWith(activeLoans: loans),
      player: current.player.copyWith(
        credits: current.player.credits - amount,
      ),
      messages: [
        ...current.messages,
        GameMessage(
          day: current.worldTime,
          text: remaining <= 0
              ? 'Loan at $systemId fully repaid.'
              : 'Repaid $amount cr toward $systemId loan. Remaining: $remaining cr.',
        ),
      ],
    );
  }

  /// Takes out insurance at [systemId] for [coverageAmount].
  void takeOutInsurance(String systemId, int coverageAmount) {
    if (state == null) return;
    final current = state!;

    // Premium is 0.05% of coverage per day
    final premium = (coverageAmount * 0.0005).round().clamp(1, 999999);

    state = current.copyWith(
      finance: current.finance.copyWith(
        insuranceAmount: coverageAmount,
        insurerSystemId: systemId,
        premiumPerDay: premium,
      ),
      messages: [
        ...current.messages,
        GameMessage(
          day: current.worldTime,
          text: 'Insured for $coverageAmount cr. Premium: $premium cr/day.',
        ),
      ],
    );
  }

  /// Buys a lottery ticket at [systemId] for 100 credits.
  void buyLotteryTicket(String systemId) {
    if (state == null) return;
    final current = state!;
    if (current.player.credits < 100) return;

    final tickets = Map<String, int>.from(current.finance.lotteryTickets);
    tickets[systemId] = (tickets[systemId] ?? 0) + 1;

    state = current.copyWith(
      finance: current.finance.copyWith(lotteryTickets: tickets),
      player: current.player.copyWith(
        credits: current.player.credits - 100,
      ),
      messages: [
        ...current.messages,
        GameMessage(
          day: current.worldTime,
          text: 'Bought lottery ticket at $systemId for 100 cr.',
        ),
      ],
    );
  }
}