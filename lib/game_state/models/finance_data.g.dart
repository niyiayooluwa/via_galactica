// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'finance_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FinanceDataImpl _$$FinanceDataImplFromJson(Map<String, dynamic> json) =>
    _$FinanceDataImpl(
      bankBalances: Map<String, int>.from(json['bankBalances'] as Map),
      activeLoans: (json['activeLoans'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, LoanData.fromJson(e as Map<String, dynamic>)),
      ),
      insuranceAmount: (json['insuranceAmount'] as num?)?.toInt(),
      insurerSystemId: json['insurerSystemId'] as String?,
      premiumPerDay: (json['premiumPerDay'] as num).toInt(),
      lotteryTickets: Map<String, int>.from(json['lotteryTickets'] as Map),
    );

Map<String, dynamic> _$$FinanceDataImplToJson(_$FinanceDataImpl instance) =>
    <String, dynamic>{
      'bankBalances': instance.bankBalances,
      'activeLoans': instance.activeLoans,
      'insuranceAmount': instance.insuranceAmount,
      'insurerSystemId': instance.insurerSystemId,
      'premiumPerDay': instance.premiumPerDay,
      'lotteryTickets': instance.lotteryTickets,
    };

_$LoanDataImpl _$$LoanDataImplFromJson(Map<String, dynamic> json) =>
    _$LoanDataImpl(
      principal: (json['principal'] as num).toInt(),
      interestRate: (json['interestRate'] as num).toDouble(),
      takenOnDay: (json['takenOnDay'] as num).toInt(),
      dueDateDay: (json['dueDateDay'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$LoanDataImplToJson(_$LoanDataImpl instance) =>
    <String, dynamic>{
      'principal': instance.principal,
      'interestRate': instance.interestRate,
      'takenOnDay': instance.takenOnDay,
      'dueDateDay': instance.dueDateDay,
    };
