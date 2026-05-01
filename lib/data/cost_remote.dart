import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AreaCost {
  final String area;
  final num baseRent;
  final num baseUtilities;
  final num baseInternet;
  final num baseGroceries;
  final String? note;

  const AreaCost({
    required this.area,
    required this.baseRent,
    required this.baseUtilities,
    required this.baseInternet,
    required this.baseGroceries,
    this.note,
  });

  factory AreaCost.fromJson(Map<String, dynamic> j) => AreaCost(
        area: j['area'] as String,
        baseRent: (j['baseRent'] as num),
        baseUtilities: (j['baseUtilities'] as num),
        baseInternet: (j['baseInternet'] as num),
        baseGroceries: (j['baseGroceries'] as num),
        note: j['note'] as String?,
      );

  CostEstimate estimate({required int people, required int bedrooms}) {
    final bedFactor = (bedrooms <= 1) ? 1.0 : (1.0 + (bedrooms - 1) * 0.35);
    final peopleFactorGroceries = people.toDouble();
    final peopleFactorUtilities = 1.0 + (people - 1) * 0.20;

    final rent = baseRent * bedFactor;
    final utilities = baseUtilities * peopleFactorUtilities;
    final internet = baseInternet;
    final groceries = baseGroceries * peopleFactorGroceries;

    return CostEstimate(rent: rent, utilities: utilities, internet: internet, groceries: groceries);
  }
}

class CostEstimate {
  final num rent, utilities, internet, groceries;
  const CostEstimate({required this.rent, required this.utilities, required this.internet, required this.groceries});
  num get total => rent + utilities + internet + groceries;
}

class CountryCostPack {
  final String? sourceName;
  final String? sourceUrl;
  final List<AreaCost> areas;

  const CountryCostPack({required this.areas, this.sourceName, this.sourceUrl});

  factory CountryCostPack.fromJson(Map<String, dynamic> j) => CountryCostPack(
        sourceName: j['sourceName'] as String?,
        sourceUrl: j['sourceUrl'] as String?,
        areas: ((j['areas'] as List?) ?? const [])
            .map((e) => AreaCost.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}

class CostRemote {
  static const _cacheKey = 'cost_json_cache_v1';

  // TODO: replace with YOUR raw github url
  static const String url = 'PASTE_YOUR_RAW_URL_HERE';

  static Future<Map<String, CountryCostPack>> load() async {
    final prefs = await SharedPreferences.getInstance();

    // 1) Try network
    try {
      final res = await http.get(Uri.parse(url));
      if (res.statusCode == 200) {
        await prefs.setString(_cacheKey, res.body);
        return _parse(res.body);
      }
    } catch (_) {
      // ignore -> fallback to cache
    }

    // 2) Fallback to cache
    final cached = prefs.getString(_cacheKey);
    if (cached != null && cached.isNotEmpty) {
      return _parse(cached);
    }

    // 3) Nothing available
    return {};
  }

  static Map<String, CountryCostPack> _parse(String body) {
    final decoded = jsonDecode(body) as Map<String, dynamic>;
    return decoded.map((code, packJson) {
      return MapEntry(code, CountryCostPack.fromJson(packJson as Map<String, dynamic>));
    });
  }
}