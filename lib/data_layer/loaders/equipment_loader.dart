import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/equipment_definition.dart';

class EquipmentLoader {
  static List<EquipmentDefinition>? _cache;

  static Future<List<EquipmentDefinition>> load() async {
    if (_cache != null) return _cache!;
    final raw = await rootBundle.loadString('assets/data/equipment.json');
    final list = json.decode(raw) as List;
    _cache = list.map((e) => EquipmentDefinition.fromJson(e)).toList();
    return _cache!;
  }
}
