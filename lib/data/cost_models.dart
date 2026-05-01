import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

class CountryCostData {
  final String sourceName;
  final String sourceUrl;
  final String currency;
  final List<AreaCost> areas;

  const CountryCostData({
    required this.sourceName,
    required this.sourceUrl,
    required this.currency,
    required this.areas,
  });

  factory CountryCostData.fromJson(
    String countryCode,
    Map<String, dynamic> json,
  ) {
    final currency = (json['currency'] ?? '').toString().trim();

    return CountryCostData(
      sourceName: (json['sourceName'] ?? '').toString(),
      sourceUrl: (json['sourceUrl'] ?? '').toString(),
      currency: currency.isNotEmpty ? currency : _defaultCurrency(countryCode),
      areas: ((json['areas'] as List?) ?? const [])
          .whereType<Map>()
          .map((e) => AreaCost.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
    );
  }

  static String _defaultCurrency(String code) {
    switch (code) {
      case 'ZA':
        return 'ZAR';
      case 'GB':
        return 'GBP';
      case 'US':
        return 'USD';
      case 'AE':
        return 'AED';
      default:
        return 'EUR';
    }
  }
}

class AreaCost {
  final String area;
  final num baseRent;
  final num baseUtilities;
  final num baseInternet;
  final num baseGroceries;
  final num baseTransport;
  final String? note;

  const AreaCost({
    required this.area,
    required this.baseRent,
    required this.baseUtilities,
    required this.baseInternet,
    required this.baseGroceries,
    required this.baseTransport,
    this.note,
  });

  factory AreaCost.fromJson(Map<String, dynamic> json) {
    num n(dynamic v, num fallback) {
      if (v == null) return fallback;
      if (v is num) return v;
      return num.tryParse(v.toString()) ?? fallback;
    }

    return AreaCost(
      area: (json['area'] ?? '').toString(),
      baseRent: n(json['baseRent'], 0),
      baseUtilities: n(json['baseUtilities'], 0),
      baseInternet: n(json['baseInternet'], 0),
      baseGroceries: n(json['baseGroceries'], 0),
      baseTransport: n(json['baseTransport'], 0),
      note: json['note']?.toString(),
    );
  }

  num rentForBedrooms(int bedrooms) {
    final b = bedrooms.clamp(1, 6);
    final factor = switch (b) {
      1 => 1.00,
      2 => 1.30,
      3 => 1.60,
      4 => 1.90,
      5 => 2.20,
      _ => 2.50,
    };
    return baseRent * factor;
  }

  num estimateTotal({
    required int bedrooms,
    required int people,
  }) {
    return rentForBedrooms(bedrooms) +
        baseUtilities +
        baseInternet +
        (baseGroceries * people) +
        (baseTransport * people);
  }
}

String currencySymbol(String code) {
  switch (code.toUpperCase()) {
    case 'EUR':
      return '€';
    case 'USD':
      return r'$';
    case 'GBP':
      return '£';
    case 'ZAR':
      return 'R';
    case 'AED':
      return 'د.إ';
    case 'MXN':
      return 'MX\$';
    case 'MAD':
      return 'MAD';
    case 'MUR':
      return 'Rs';
    case 'KES':
      return 'KSh';
    case 'QAR':
      return 'QAR';
    case 'OMR':
      return 'OMR';
    case 'GEL':
      return '₾';
    case 'AUD':
      return 'A\$';
    case 'NZD':
      return 'NZ\$';
    case 'CAD':
      return 'C\$';
    case 'CRC':
      return 'CRC';
    case 'COP':
      return 'COP';
    case 'IDR':
      return 'Rp';
    case 'THB':
      return '฿';
    case 'VND':
      return '₫';
    case 'MYR':
      return 'RM';
    case 'SGD':
      return 'S\$';
    case 'JPY':
      return '¥';
    default:
      return code.toUpperCase();
  }
}

class FxRates {
  static const String _url = 'https://open.er-api.com/v6/latest/EUR';
  static const String _cacheKey = 'fx_rates_json';
  static const String _cacheTimeKey = 'fx_rates_cached_at_ms';

  static Future<Map<String, double>> fetchRates() async {
    final prefs = await SharedPreferences.getInstance();
    final cachedAt = prefs.getInt(_cacheTimeKey);
    final now = DateTime.now().millisecondsSinceEpoch;

    final isFresh =
        cachedAt != null && (now - cachedAt) < 12 * 60 * 60 * 1000;

    if (isFresh) {
      final cached = prefs.getString(_cacheKey);
      if (cached != null) {
        return _parseRates(cached);
      }
    }

    try {
      final res = await http.get(Uri.parse(_url));
      if (res.statusCode >= 200 && res.statusCode < 300) {
        await prefs.setString(_cacheKey, res.body);
        await prefs.setInt(_cacheTimeKey, now);
        return _parseRates(res.body);
      }
    } catch (_) {
      // Fall back to cache below.
    }

    final cached = prefs.getString(_cacheKey);
    if (cached != null) {
      return _parseRates(cached);
    }

    throw Exception('Could not fetch FX rates.');
  }

  static Map<String, double> _parseRates(String jsonText) {
    final obj = jsonDecode(jsonText) as Map<String, dynamic>;
    final rates = (obj['rates'] as Map).cast<String, dynamic>();
    return rates.map((k, v) => MapEntry(k, (v as num).toDouble()));
  }

  static double convert({
    required double amount,
    required String from,
    required String to,
    required Map<String, double> eurRates,
  }) {
    final f = from.toUpperCase();
    final t = to.toUpperCase();

    if (f == t) return amount;

    if (f == 'EUR') {
      final toRate = eurRates[t] ?? 1.0;
      return amount * toRate;
    }

    if (t == 'EUR') {
      final fromRate = eurRates[f] ?? 1.0;
      return amount / fromRate;
    }

    final fromRate = eurRates[f] ?? 1.0;
    final toRate = eurRates[t] ?? 1.0;
    final eur = amount / fromRate;
    return eur * toRate;
  }
}

class CostModels {
  static const String defaultJsonUrl =
      'https://raw.githubusercontent.com/AJ81xpt/expatlife-app/main/cost/cost_by_country.json';

  static const String _cacheKey = 'cost_by_country_json';
  static const String _cacheTimeKey = 'cost_by_country_cached_at';
  static const String _bundledAssetPath = 'assets/data/cost_by_country.json';

  static Future<Map<String, CountryCostData>> fetchAll({String? url}) async {
    final u = url ?? defaultJsonUrl;

    try {
      final res = await http.get(Uri.parse(u));
      if (res.statusCode >= 200 && res.statusCode < 300) {
        await _saveCache(res.body);
        return _parse(res.body);
      }
    } catch (_) {
      // Fall through to cache and bundled fallback.
    }

    final cached = await _loadCache();
    if (cached != null) {
      return _parse(cached);
    }

    final bundled = await rootBundle.loadString(_bundledAssetPath);
    return _parse(bundled);
  }

  static Future<void> forceRefresh({String? url}) async {
    final u = url ?? defaultJsonUrl;
    final res = await http.get(Uri.parse(u));
    if (res.statusCode < 200 || res.statusCode >= 300) {
      throw Exception('HTTP ${res.statusCode}: ${res.reasonPhrase}');
    }
    await _saveCache(res.body);
  }

  static Future<DateTime?> cachedAt() async {
    final prefs = await SharedPreferences.getInstance();
    final ms = prefs.getInt(_cacheTimeKey);
    if (ms == null) return null;
    return DateTime.fromMillisecondsSinceEpoch(ms);
  }

  static Future<void> openSource(String url) async {
    final uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  static Map<String, CountryCostData> _parse(String jsonText) {
    final decoded = jsonDecode(jsonText) as Map<String, dynamic>;
    return decoded.map(
      (code, value) => MapEntry(
        code,
        CountryCostData.fromJson(code, value as Map<String, dynamic>),
      ),
    );
  }

  static Future<void> _saveCache(String jsonText) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_cacheKey, jsonText);
    await prefs.setInt(_cacheTimeKey, DateTime.now().millisecondsSinceEpoch);
  }

  static Future<String?> _loadCache() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_cacheKey);
  }
}