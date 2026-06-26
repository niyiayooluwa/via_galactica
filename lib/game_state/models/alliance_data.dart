import 'package:freezed_annotation/freezed_annotation.dart';
import 'enums.dart';

part 'alliance_data.freezed.dart';
part 'alliance_data.g.dart';

@freezed
abstract class AllianceData with _$AllianceData {
  const factory AllianceData({
    required String id,
    required String name,
    required Alliance alliance,
    required List<String> memberSystemIds,
    required String headquartersId,
  }) = _AllianceData;

  factory AllianceData.fromJson(Map<String, dynamic> json) =>
      _$AllianceDataFromJson(json);
}