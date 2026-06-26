import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/ship_definition.dart';

class ShipsLoader {
  static List<ShipDefinition>? _cache;

  static Future<List<ShipDefinition>> load() async {
    if (_cache != null) return _cache!;
    final raw = await rootBundle.loadString('assets/data/ships.json');
    final list = json.decode(raw) as List;
    _cache = list.map((e) => ShipDefinition.fromJson(e)).toList();
    return _cache!;
  }
}
