import 'package:freezed_annotation/freezed_annotation.dart';

part 'star_gate_data.freezed.dart';
part 'star_gate_data.g.dart';

/// Data for a star gate within a system.
@freezed
class StarGateData with _$StarGateData {
  /// Constructor.
  const factory StarGateData({
    required String destinationSystemId,
    required double distance,
    required int tollFee,
    required bool isOpen,
  }) = _StarGateData;

  /// Json deserialization.
  factory StarGateData.fromJson(Map<String, dynamic> json) =>
      _$StarGateDataFromJson(json);
}
