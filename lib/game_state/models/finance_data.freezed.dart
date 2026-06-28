// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'finance_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

FinanceData _$FinanceDataFromJson(Map<String, dynamic> json) {
  return _FinanceData.fromJson(json);
}

/// @nodoc
mixin _$FinanceData {
  Map<String, int> get bankBalances => throw _privateConstructorUsedError;
  Map<String, LoanData> get activeLoans => throw _privateConstructorUsedError;
  int? get insuranceAmount => throw _privateConstructorUsedError;
  String? get insurerSystemId => throw _privateConstructorUsedError;
  int get premiumPerDay => throw _privateConstructorUsedError;
  Map<String, int> get lotteryTickets => throw _privateConstructorUsedError;

  /// Serializes this FinanceData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FinanceData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FinanceDataCopyWith<FinanceData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FinanceDataCopyWith<$Res> {
  factory $FinanceDataCopyWith(
    FinanceData value,
    $Res Function(FinanceData) then,
  ) = _$FinanceDataCopyWithImpl<$Res, FinanceData>;
  @useResult
  $Res call({
    Map<String, int> bankBalances,
    Map<String, LoanData> activeLoans,
    int? insuranceAmount,
    String? insurerSystemId,
    int premiumPerDay,
    Map<String, int> lotteryTickets,
  });
}

/// @nodoc
class _$FinanceDataCopyWithImpl<$Res, $Val extends FinanceData>
    implements $FinanceDataCopyWith<$Res> {
  _$FinanceDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FinanceData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? bankBalances = null,
    Object? activeLoans = null,
    Object? insuranceAmount = freezed,
    Object? insurerSystemId = freezed,
    Object? premiumPerDay = null,
    Object? lotteryTickets = null,
  }) {
    return _then(
      _value.copyWith(
            bankBalances:
                null == bankBalances
                    ? _value.bankBalances
                    : bankBalances // ignore: cast_nullable_to_non_nullable
                        as Map<String, int>,
            activeLoans:
                null == activeLoans
                    ? _value.activeLoans
                    : activeLoans // ignore: cast_nullable_to_non_nullable
                        as Map<String, LoanData>,
            insuranceAmount:
                freezed == insuranceAmount
                    ? _value.insuranceAmount
                    : insuranceAmount // ignore: cast_nullable_to_non_nullable
                        as int?,
            insurerSystemId:
                freezed == insurerSystemId
                    ? _value.insurerSystemId
                    : insurerSystemId // ignore: cast_nullable_to_non_nullable
                        as String?,
            premiumPerDay:
                null == premiumPerDay
                    ? _value.premiumPerDay
                    : premiumPerDay // ignore: cast_nullable_to_non_nullable
                        as int,
            lotteryTickets:
                null == lotteryTickets
                    ? _value.lotteryTickets
                    : lotteryTickets // ignore: cast_nullable_to_non_nullable
                        as Map<String, int>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FinanceDataImplCopyWith<$Res>
    implements $FinanceDataCopyWith<$Res> {
  factory _$$FinanceDataImplCopyWith(
    _$FinanceDataImpl value,
    $Res Function(_$FinanceDataImpl) then,
  ) = __$$FinanceDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    Map<String, int> bankBalances,
    Map<String, LoanData> activeLoans,
    int? insuranceAmount,
    String? insurerSystemId,
    int premiumPerDay,
    Map<String, int> lotteryTickets,
  });
}

/// @nodoc
class __$$FinanceDataImplCopyWithImpl<$Res>
    extends _$FinanceDataCopyWithImpl<$Res, _$FinanceDataImpl>
    implements _$$FinanceDataImplCopyWith<$Res> {
  __$$FinanceDataImplCopyWithImpl(
    _$FinanceDataImpl _value,
    $Res Function(_$FinanceDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FinanceData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? bankBalances = null,
    Object? activeLoans = null,
    Object? insuranceAmount = freezed,
    Object? insurerSystemId = freezed,
    Object? premiumPerDay = null,
    Object? lotteryTickets = null,
  }) {
    return _then(
      _$FinanceDataImpl(
        bankBalances:
            null == bankBalances
                ? _value._bankBalances
                : bankBalances // ignore: cast_nullable_to_non_nullable
                    as Map<String, int>,
        activeLoans:
            null == activeLoans
                ? _value._activeLoans
                : activeLoans // ignore: cast_nullable_to_non_nullable
                    as Map<String, LoanData>,
        insuranceAmount:
            freezed == insuranceAmount
                ? _value.insuranceAmount
                : insuranceAmount // ignore: cast_nullable_to_non_nullable
                    as int?,
        insurerSystemId:
            freezed == insurerSystemId
                ? _value.insurerSystemId
                : insurerSystemId // ignore: cast_nullable_to_non_nullable
                    as String?,
        premiumPerDay:
            null == premiumPerDay
                ? _value.premiumPerDay
                : premiumPerDay // ignore: cast_nullable_to_non_nullable
                    as int,
        lotteryTickets:
            null == lotteryTickets
                ? _value._lotteryTickets
                : lotteryTickets // ignore: cast_nullable_to_non_nullable
                    as Map<String, int>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FinanceDataImpl implements _FinanceData {
  const _$FinanceDataImpl({
    required final Map<String, int> bankBalances,
    required final Map<String, LoanData> activeLoans,
    this.insuranceAmount,
    this.insurerSystemId,
    required this.premiumPerDay,
    required final Map<String, int> lotteryTickets,
  }) : _bankBalances = bankBalances,
       _activeLoans = activeLoans,
       _lotteryTickets = lotteryTickets;

  factory _$FinanceDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$FinanceDataImplFromJson(json);

  final Map<String, int> _bankBalances;
  @override
  Map<String, int> get bankBalances {
    if (_bankBalances is EqualUnmodifiableMapView) return _bankBalances;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_bankBalances);
  }

  final Map<String, LoanData> _activeLoans;
  @override
  Map<String, LoanData> get activeLoans {
    if (_activeLoans is EqualUnmodifiableMapView) return _activeLoans;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_activeLoans);
  }

  @override
  final int? insuranceAmount;
  @override
  final String? insurerSystemId;
  @override
  final int premiumPerDay;
  final Map<String, int> _lotteryTickets;
  @override
  Map<String, int> get lotteryTickets {
    if (_lotteryTickets is EqualUnmodifiableMapView) return _lotteryTickets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_lotteryTickets);
  }

  @override
  String toString() {
    return 'FinanceData(bankBalances: $bankBalances, activeLoans: $activeLoans, insuranceAmount: $insuranceAmount, insurerSystemId: $insurerSystemId, premiumPerDay: $premiumPerDay, lotteryTickets: $lotteryTickets)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FinanceDataImpl &&
            const DeepCollectionEquality().equals(
              other._bankBalances,
              _bankBalances,
            ) &&
            const DeepCollectionEquality().equals(
              other._activeLoans,
              _activeLoans,
            ) &&
            (identical(other.insuranceAmount, insuranceAmount) ||
                other.insuranceAmount == insuranceAmount) &&
            (identical(other.insurerSystemId, insurerSystemId) ||
                other.insurerSystemId == insurerSystemId) &&
            (identical(other.premiumPerDay, premiumPerDay) ||
                other.premiumPerDay == premiumPerDay) &&
            const DeepCollectionEquality().equals(
              other._lotteryTickets,
              _lotteryTickets,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_bankBalances),
    const DeepCollectionEquality().hash(_activeLoans),
    insuranceAmount,
    insurerSystemId,
    premiumPerDay,
    const DeepCollectionEquality().hash(_lotteryTickets),
  );

  /// Create a copy of FinanceData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FinanceDataImplCopyWith<_$FinanceDataImpl> get copyWith =>
      __$$FinanceDataImplCopyWithImpl<_$FinanceDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FinanceDataImplToJson(this);
  }
}

abstract class _FinanceData implements FinanceData {
  const factory _FinanceData({
    required final Map<String, int> bankBalances,
    required final Map<String, LoanData> activeLoans,
    final int? insuranceAmount,
    final String? insurerSystemId,
    required final int premiumPerDay,
    required final Map<String, int> lotteryTickets,
  }) = _$FinanceDataImpl;

  factory _FinanceData.fromJson(Map<String, dynamic> json) =
      _$FinanceDataImpl.fromJson;

  @override
  Map<String, int> get bankBalances;
  @override
  Map<String, LoanData> get activeLoans;
  @override
  int? get insuranceAmount;
  @override
  String? get insurerSystemId;
  @override
  int get premiumPerDay;
  @override
  Map<String, int> get lotteryTickets;

  /// Create a copy of FinanceData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FinanceDataImplCopyWith<_$FinanceDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LoanData _$LoanDataFromJson(Map<String, dynamic> json) {
  return _LoanData.fromJson(json);
}

/// @nodoc
mixin _$LoanData {
  int get principal => throw _privateConstructorUsedError;
  double get interestRate => throw _privateConstructorUsedError;
  int get takenOnDay => throw _privateConstructorUsedError;
  int? get dueDateDay => throw _privateConstructorUsedError;

  /// Serializes this LoanData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LoanData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LoanDataCopyWith<LoanData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoanDataCopyWith<$Res> {
  factory $LoanDataCopyWith(LoanData value, $Res Function(LoanData) then) =
      _$LoanDataCopyWithImpl<$Res, LoanData>;
  @useResult
  $Res call({
    int principal,
    double interestRate,
    int takenOnDay,
    int? dueDateDay,
  });
}

/// @nodoc
class _$LoanDataCopyWithImpl<$Res, $Val extends LoanData>
    implements $LoanDataCopyWith<$Res> {
  _$LoanDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LoanData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? principal = null,
    Object? interestRate = null,
    Object? takenOnDay = null,
    Object? dueDateDay = freezed,
  }) {
    return _then(
      _value.copyWith(
            principal:
                null == principal
                    ? _value.principal
                    : principal // ignore: cast_nullable_to_non_nullable
                        as int,
            interestRate:
                null == interestRate
                    ? _value.interestRate
                    : interestRate // ignore: cast_nullable_to_non_nullable
                        as double,
            takenOnDay:
                null == takenOnDay
                    ? _value.takenOnDay
                    : takenOnDay // ignore: cast_nullable_to_non_nullable
                        as int,
            dueDateDay:
                freezed == dueDateDay
                    ? _value.dueDateDay
                    : dueDateDay // ignore: cast_nullable_to_non_nullable
                        as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LoanDataImplCopyWith<$Res>
    implements $LoanDataCopyWith<$Res> {
  factory _$$LoanDataImplCopyWith(
    _$LoanDataImpl value,
    $Res Function(_$LoanDataImpl) then,
  ) = __$$LoanDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int principal,
    double interestRate,
    int takenOnDay,
    int? dueDateDay,
  });
}

/// @nodoc
class __$$LoanDataImplCopyWithImpl<$Res>
    extends _$LoanDataCopyWithImpl<$Res, _$LoanDataImpl>
    implements _$$LoanDataImplCopyWith<$Res> {
  __$$LoanDataImplCopyWithImpl(
    _$LoanDataImpl _value,
    $Res Function(_$LoanDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LoanData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? principal = null,
    Object? interestRate = null,
    Object? takenOnDay = null,
    Object? dueDateDay = freezed,
  }) {
    return _then(
      _$LoanDataImpl(
        principal:
            null == principal
                ? _value.principal
                : principal // ignore: cast_nullable_to_non_nullable
                    as int,
        interestRate:
            null == interestRate
                ? _value.interestRate
                : interestRate // ignore: cast_nullable_to_non_nullable
                    as double,
        takenOnDay:
            null == takenOnDay
                ? _value.takenOnDay
                : takenOnDay // ignore: cast_nullable_to_non_nullable
                    as int,
        dueDateDay:
            freezed == dueDateDay
                ? _value.dueDateDay
                : dueDateDay // ignore: cast_nullable_to_non_nullable
                    as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LoanDataImpl implements _LoanData {
  const _$LoanDataImpl({
    required this.principal,
    required this.interestRate,
    required this.takenOnDay,
    this.dueDateDay,
  });

  factory _$LoanDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$LoanDataImplFromJson(json);

  @override
  final int principal;
  @override
  final double interestRate;
  @override
  final int takenOnDay;
  @override
  final int? dueDateDay;

  @override
  String toString() {
    return 'LoanData(principal: $principal, interestRate: $interestRate, takenOnDay: $takenOnDay, dueDateDay: $dueDateDay)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoanDataImpl &&
            (identical(other.principal, principal) ||
                other.principal == principal) &&
            (identical(other.interestRate, interestRate) ||
                other.interestRate == interestRate) &&
            (identical(other.takenOnDay, takenOnDay) ||
                other.takenOnDay == takenOnDay) &&
            (identical(other.dueDateDay, dueDateDay) ||
                other.dueDateDay == dueDateDay));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, principal, interestRate, takenOnDay, dueDateDay);

  /// Create a copy of LoanData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoanDataImplCopyWith<_$LoanDataImpl> get copyWith =>
      __$$LoanDataImplCopyWithImpl<_$LoanDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LoanDataImplToJson(this);
  }
}

abstract class _LoanData implements LoanData {
  const factory _LoanData({
    required final int principal,
    required final double interestRate,
    required final int takenOnDay,
    final int? dueDateDay,
  }) = _$LoanDataImpl;

  factory _LoanData.fromJson(Map<String, dynamic> json) =
      _$LoanDataImpl.fromJson;

  @override
  int get principal;
  @override
  double get interestRate;
  @override
  int get takenOnDay;
  @override
  int? get dueDateDay;

  /// Create a copy of LoanData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoanDataImplCopyWith<_$LoanDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
