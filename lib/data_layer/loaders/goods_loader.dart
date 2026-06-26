import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/good_definition.dart';

class GoodsLoader {
  static List<GoodDefinition>? _cache;

  static Future<List<GoodDefinition>> load() async {
    if (_cache != null) return _cache!;
    final raw = await rootBundle.loadString('assets/data/goods.json');
    final list = json.decode(raw) as List;
    _cache = list.map((e) => GoodDefinition.fromJson(e)).toList();
    return _cache!;
  }
}
