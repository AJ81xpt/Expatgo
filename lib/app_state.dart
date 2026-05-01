import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data/countries.dart';

class AppState extends ChangeNotifier {
  static const _selectedCountryKey = 'selected_country_code';
  static const _displayNameKey = 'display_name';
  static const _savedCountriesKey = 'saved_country_codes';
  static const _currencyOverrideKey = 'currency_override';
  static const _viewedVisaKey = 'viewed_visa';
  static const _viewedCostKey = 'viewed_cost';
  static const _viewedRealityCheckKey = 'viewed_reality_check';
  static const _tasksKey = 'tasks_by_country';

  Country _selectedCountry = countries.first;
  bool _hasSelectedCountry = false;

  String _displayName = '';
  String? _currencyOverride;

  final Set<String> _savedCountryCodes = {};
  final Map<String, Set<String>> _completedTasksByCountry = {};

  bool _viewedVisa = false;
  bool _viewedCost = false;
  bool _viewedRealityCheck = false;

  bool _isLoaded = false;

  Country get selectedCountry => _selectedCountry;
  bool get hasSelectedCountry => _hasSelectedCountry;

  String get displayName => _displayName;
  String? get currencyOverride => _currencyOverride;
  Set<String> get savedCountryCodes => _savedCountryCodes;

  bool get viewedVisa => _viewedVisa;
  bool get viewedCost => _viewedCost;
  bool get viewedRealityCheck => _viewedRealityCheck;
  bool get isLoaded => _isLoaded;

  AppState() {
    _loadFromPrefs();
  }

  Future<void> _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();

    final savedCode = prefs.getString(_selectedCountryKey);
    if (savedCode != null && savedCode.trim().isNotEmpty) {
      final matched = _countryByCodeOrNull(savedCode);
      if (matched != null) {
        _selectedCountry = matched;
        _hasSelectedCountry = true;
      }
    }

    _displayName = prefs.getString(_displayNameKey) ?? '';

    final savedCurrency = prefs.getString(_currencyOverrideKey);
    if (savedCurrency != null && savedCurrency.trim().isNotEmpty) {
      _currencyOverride = savedCurrency.trim().toUpperCase();
    }

    final savedCountries = prefs.getStringList(_savedCountriesKey) ?? <String>[];
    _savedCountryCodes
      ..clear()
      ..addAll(savedCountries);

    _viewedVisa = prefs.getBool(_viewedVisaKey) ?? false;
    _viewedCost = prefs.getBool(_viewedCostKey) ?? false;
    _viewedRealityCheck = prefs.getBool(_viewedRealityCheckKey) ?? false;

    final rawTasks = prefs.getString(_tasksKey);
    if (rawTasks != null && rawTasks.isNotEmpty) {
      try {
        final decoded = jsonDecode(rawTasks) as Map<String, dynamic>;
        _completedTasksByCountry.clear();

        decoded.forEach((countryCode, value) {
          if (value is List) {
            _completedTasksByCountry[countryCode] =
                value.map((e) => e.toString()).toSet();
          }
        });
      } catch (_) {
        // Ignore bad stored task data and continue gracefully.
      }
    }

    _isLoaded = true;
    notifyListeners();
  }

  Country? _countryByCodeOrNull(String code) {
    try {
      return countries.firstWhere((c) => c.code == code);
    } catch (_) {
      return null;
    }
  }

  Future<void> setCountry(Country country) async {
    _selectedCountry = country;
    _hasSelectedCountry = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_selectedCountryKey, country.code);
  }

  Future<void> clearSelectedCountry() async {
    _hasSelectedCountry = false;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_selectedCountryKey);
  }

  Future<void> setDisplayName(String value) async {
    _displayName = value;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_displayNameKey, value);
  }

  Future<void> setCurrencyOverride(String? value) async {
    final cleaned = value?.trim();
    _currencyOverride =
        (cleaned == null || cleaned.isEmpty) ? null : cleaned.toUpperCase();
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    if (_currencyOverride == null) {
      await prefs.remove(_currencyOverrideKey);
    } else {
      await prefs.setString(_currencyOverrideKey, _currencyOverride!);
    }
  }

  Future<void> clearCurrencyOverride() async {
    _currencyOverride = null;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currencyOverrideKey);
  }

  bool isCountrySaved(String code) {
    return _savedCountryCodes.contains(code);
  }

  Future<void> toggleSavedCountry(String code) async {
    if (_savedCountryCodes.contains(code)) {
      _savedCountryCodes.remove(code);
    } else {
      _savedCountryCodes.add(code);
    }
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_savedCountriesKey, _savedCountryCodes.toList());
  }

  Future<void> markViewedVisa() async {
    if (_viewedVisa) return;
    _viewedVisa = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_viewedVisaKey, true);
  }

  Future<void> markViewedCost() async {
    if (_viewedCost) return;
    _viewedCost = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_viewedCostKey, true);
  }

  Future<void> markViewedRealityCheck() async {
    if (_viewedRealityCheck) return;
    _viewedRealityCheck = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_viewedRealityCheckKey, true);
  }

  Future<void> resetViewedTools() async {
    _viewedVisa = false;
    _viewedCost = false;
    _viewedRealityCheck = false;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_viewedVisaKey, false);
    await prefs.setBool(_viewedCostKey, false);
    await prefs.setBool(_viewedRealityCheckKey, false);
  }

  List<String> tasksForCountry(String code) {
    switch (code) {
      case 'PT':
        return const [
          'Research D visa or residency route',
          'Estimate monthly living costs',
          'Review healthcare registration basics',
          'Shortlist cities like Lisbon or Porto',
          'Prepare passport and core documents',
        ];
      case 'ES':
        return const [
          'Research visa or residency pathway',
          'Estimate monthly living costs',
          'Review healthcare access basics',
          'Shortlist cities like Madrid or Valencia',
          'Prepare passport and core documents',
        ];
      case 'GB':
        return const [
          'Check visa eligibility',
          'Estimate monthly living costs',
          'Review NHS and GP registration basics',
          'Shortlist cities like London or Manchester',
          'Prepare passport and supporting documents',
        ];
      case 'DE':
        return const [
          'Check residence permit or visa route',
          'Estimate monthly living costs',
          'Review health insurance basics',
          'Shortlist cities like Berlin or Munich',
          'Prepare documents for registration',
        ];
      case 'NL':
        return const [
          'Check IND permit route',
          'Estimate monthly living costs',
          'Review health insurance basics',
          'Shortlist cities like Amsterdam or Rotterdam',
          'Prepare passport and supporting documents',
        ];
      case 'FR':
        return const [
          'Check visa or residency route',
          'Estimate monthly living costs',
          'Review healthcare basics',
          'Shortlist cities like Paris or Lyon',
          'Prepare key documents',
        ];
      case 'CA':
        return const [
          'Check visa or immigration pathway',
          'Estimate monthly living costs',
          'Review provincial healthcare basics',
          'Shortlist cities like Toronto or Vancouver',
          'Prepare key documents',
        ];
      case 'AU':
        return const [
          'Check visa pathway',
          'Estimate monthly living costs',
          'Review Medicare basics',
          'Shortlist cities like Sydney or Melbourne',
          'Prepare key documents',
        ];
      default:
        return const [
          'Research visa options',
          'Estimate monthly budget',
          'Review healthcare basics',
          'Shortlist cities',
          'Prepare key documents',
        ];
    }
  }

  bool isDone(String countryCode, String task) {
    return _completedTasksByCountry[countryCode]?.contains(task) ?? false;
  }

  Future<void> toggleTaskDone(String countryCode, String task) async {
    final set =
        _completedTasksByCountry.putIfAbsent(countryCode, () => <String>{});

    if (set.contains(task)) {
      set.remove(task);
    } else {
      set.add(task);
    }

    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final encoded = _completedTasksByCountry.map(
      (key, value) => MapEntry(key, value.toList()),
    );
    await prefs.setString(_tasksKey, jsonEncode(encoded));
  }

  Future<void> clearTaskProgressForCountry(String countryCode) async {
    _completedTasksByCountry.remove(countryCode);
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final encoded = _completedTasksByCountry.map(
      (key, value) => MapEntry(key, value.toList()),
    );
    await prefs.setString(_tasksKey, jsonEncode(encoded));
  }
}