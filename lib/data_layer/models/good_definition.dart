import '../../game_state/models/enums.dart';
import 'package:freezed_annotation/freezed_annotation.dart';


part 'good_definition.freezed.dart';
part 'good_definition.g.dart';

@freezed
abstract class GoodDefinition with _$GoodDefinition {
  const factory GoodDefinition({
    required String id,
    required String name,
    required int basePrice,
    required double volatility,
    required Map<String, GoodLegalStatus> legalStatus,
  }) = _GoodDefinition;

  factory GoodDefinition.fromJson(Map<String, dynamic> json) =>
      _$GoodDefinitionFromJson(json);
}
