import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app_state.dart';
import '../data/cost_models.dart';

class CostScreen extends StatefulWidget {
  const CostScreen({super.key});

  @override
  State<CostScreen> createState() => _CostScreenState();
}

class _CostScreenState extends State<CostScreen> {
  late Future<Map<String, CountryCostData>> _costFuture;
  late Future<Map<String, double>> _fxFuture;

  int _people = 1;
  int _bedrooms = 1;
  int _selectedAreaIndex = 0;

  @override
  void initState() {
    super.initState();
    _costFuture = CostModels.fetchAll();
    _fxFuture = FxRates.fetchRates();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AppState>().markViewedCost();
    });
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final selectedCountry = app.selectedCountry;

    final displayCurrency =
        (app.currencyOverride != null && app.currencyOverride!.trim().isNotEmpty)
            ? app.currencyOverride!.trim().toUpperCase()
            : selectedCountry.currencyCode.toUpperCase();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cost Calculator'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              setState(() {
                _costFuture = CostModels.fetchAll();
                _fxFuture = FxRates.fetchRates();
              });
            },
          ),
        ],
      ),
      body: FutureBuilder<Map<String, CountryCostData>>(
        future: _costFuture,
        builder: (context, costSnap) {
          if (costSnap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          if (costSnap.hasError || !costSnap.hasData) {
            return _ErrorState(
              message: 'Could not load cost data.',
              onRetry: () {
                setState(() {
                  _costFuture = CostModels.fetchAll();
                });
              },
            );
          }

          final costMap = costSnap.data!;
          final costData = costMap[selectedCountry.code];

          if (costData == null || costData.areas.isEmpty) {
            return _NoCostDataState(
              countryName: selectedCountry.name,
            );
          }

          if (_selectedAreaIndex >= costData.areas.length) {
            _selectedAreaIndex = 0;
          }

          final area = costData.areas[_selectedAreaIndex];

          return FutureBuilder<Map<String, double>>(
            future: _fxFuture,
            builder: (context, fxSnap) {
              if (fxSnap.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }

              if (fxSnap.hasError || !fxSnap.hasData) {
                return _ErrorState(
                  message: 'Could not load exchange rates.',
                  onRetry: () {
                    setState(() {
                      _fxFuture = FxRates.fetchRates();
                    });
                  },
                );
              }

              final rates = fxSnap.data!;
              final localTotal =
                  area.estimateTotal(bedrooms: _bedrooms, people: _people).toDouble();

              final convertedTotal = FxRates.convert(
                amount: localTotal,
                from: costData.currency,
                to: displayCurrency,
                eurRates: rates,
              );

              final convertedRent = FxRates.convert(
                amount: area.rentForBedrooms(_bedrooms).toDouble(),
                from: costData.currency,
                to: displayCurrency,
                eurRates: rates,
              );

              final convertedUtilities = FxRates.convert(
                amount: area.baseUtilities.toDouble(),
                from: costData.currency,
                to: displayCurrency,
                eurRates: rates,
              );

              final convertedInternet = FxRates.convert(
                amount: area.baseInternet.toDouble(),
                from: costData.currency,
                to: displayCurrency,
                eurRates: rates,
              );

              final convertedGroceries = FxRates.convert(
                amount: (area.baseGroceries * _people).toDouble(),
                from: costData.currency,
                to: displayCurrency,
                eurRates: rates,
              );

              final convertedTransport = FxRates.convert(
                amount: (area.baseTransport * _people).toDouble(),
                from: costData.currency,
                to: displayCurrency,
                eurRates: rates,
              );

              final symbol = currencySymbol(displayCurrency);

              return ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _HeroCard(
                    title: '${selectedCountry.flag} ${selectedCountry.name}',
                    subtitle: 'Estimated monthly living cost for planning',
                    amountText: '$symbol ${convertedTotal.toStringAsFixed(0)}',
                    areaText: area.area,
                    footnote:
                        'Based on selected area, household size, and bedroom estimate.',
                  ),
                  const SizedBox(height: 16),
                  Card(
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          DropdownButtonFormField<int>(
                            value: _selectedAreaIndex,
                            decoration: const InputDecoration(
                              labelText: 'Area',
                              border: OutlineInputBorder(),
                            ),
                            items: List.generate(
                              costData.areas.length,
                              (i) => DropdownMenuItem(
                                value: i,
                                child: Text(costData.areas[i].area),
                              ),
                            ),
                            onChanged: (value) {
                              if (value == null) return;
                              setState(() => _selectedAreaIndex = value);
                            },
                          ),
                          const SizedBox(height: 14),
                          _StepperRow(
                            label: 'People',
                            value: _people,
                            onMinus: _people > 1 ? () => setState(() => _people--) : null,
                            onPlus: () => setState(() => _people++),
                          ),
                          const SizedBox(height: 8),
                          _StepperRow(
                            label: 'Bedrooms',
                            value: _bedrooms,
                            onMinus:
                                _bedrooms > 1 ? () => setState(() => _bedrooms--) : null,
                            onPlus:
                                _bedrooms < 6 ? () => setState(() => _bedrooms++) : null,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _BreakdownCard(
                    currencyCode: displayCurrency,
                    amountRent: convertedRent,
                    amountUtilities: convertedUtilities,
                    amountInternet: convertedInternet,
                    amountGroceries: convertedGroceries,
                    amountTransport: convertedTransport,
                  ),
                  const SizedBox(height: 16),
                  Card(
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'About this estimate',
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Costs are intended for planning and comparison. Housing, groceries, and transport can vary by lifestyle, district, and season.',
                            style: TextStyle(
                              color: Colors.grey[800],
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Source: ${costData.sourceName.isNotEmpty ? costData.sourceName : 'Expatgo data'}',
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (area.note != null && area.note!.trim().isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          area.note!,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ],
                ],
              );
            },
          );
        },
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String amountText;
  final String areaText;
  final String footnote;

  const _HeroCard({
    required this.title,
    required this.subtitle,
    required this.amountText,
    required this.areaText,
    required this.footnote,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          colors: [scheme.primaryContainer, scheme.secondaryContainer],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),
          Text(
            amountText,
            style: textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _MiniPill(text: areaText),
              const SizedBox(width: 8),
              const _MiniPill(text: 'Planning estimate'),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            footnote,
            style: TextStyle(
              color: Colors.grey[800],
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniPill extends StatelessWidget {
  final String text;

  const _MiniPill({
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.7),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.w700),
      ),
    );
  }
}

class _BreakdownCard extends StatelessWidget {
  final String currencyCode;
  final double amountRent;
  final double amountUtilities;
  final double amountInternet;
  final double amountGroceries;
  final double amountTransport;

  const _BreakdownCard({
    required this.currencyCode,
    required this.amountRent,
    required this.amountUtilities,
    required this.amountInternet,
    required this.amountGroceries,
    required this.amountTransport,
  });

  @override
  Widget build(BuildContext context) {
    final symbol = currencySymbol(currencyCode);

    Widget row(String label, double value, IconData icon) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Icon(icon, size: 20),
            const SizedBox(width: 10),
            Expanded(child: Text(label)),
            Text(
              '$symbol ${value.toStringAsFixed(0)}',
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ],
        ),
      );
    }

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Monthly breakdown',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 12),
            row('Rent', amountRent, Icons.home_outlined),
            row('Utilities', amountUtilities, Icons.flash_on_outlined),
            row('Internet', amountInternet, Icons.wifi_outlined),
            row('Groceries', amountGroceries, Icons.shopping_cart_outlined),
            row('Transport', amountTransport, Icons.directions_bus_outlined),
          ],
        ),
      ),
    );
  }
}

class _StepperRow extends StatelessWidget {
  final String label;
  final int value;
  final VoidCallback? onMinus;
  final VoidCallback? onPlus;

  const _StepperRow({
    required this.label,
    required this.value,
    required this.onMinus,
    required this.onPlus,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
        IconButton(
          onPressed: onMinus,
          icon: const Icon(Icons.remove_circle_outline),
        ),
        Text(
          '$value',
          style: const TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 16,
          ),
        ),
        IconButton(
          onPressed: onPlus,
          icon: const Icon(Icons.add_circle_outline),
        ),
      ],
    );
  }
}

class _NoCostDataState extends StatelessWidget {
  final String countryName;

  const _NoCostDataState({
    required this.countryName,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.info_outline, size: 40),
                const SizedBox(height: 12),
                Text(
                  'Detailed cost data is not available yet for $countryName.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Keep this country in your shortlist and use the converter or toolkit while we expand support.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorState({
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, size: 40),
                const SizedBox(height: 12),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: onRetry,
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}