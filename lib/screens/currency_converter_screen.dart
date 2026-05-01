import 'package:flutter/material.dart';

import '../data/cost_models.dart';

class CurrencyConverterScreen extends StatefulWidget {
  final String? initialFromCurrency;
  final String? initialToCurrency;

  const CurrencyConverterScreen({
    super.key,
    this.initialFromCurrency,
    this.initialToCurrency,
  });

  @override
  State<CurrencyConverterScreen> createState() =>
      _CurrencyConverterScreenState();
}

class _CurrencyConverterScreenState extends State<CurrencyConverterScreen> {
  late Future<Map<String, double>> _fxFuture;
  final TextEditingController _amountController =
      TextEditingController(text: '100');

  static const List<String> _currencies = [
    'EUR',
    'USD',
    'GBP',
    'ZAR',
    'AED',
    'MXN',
    'AUD',
    'NZD',
    'CAD',
    'JPY',
    'SGD',
    'THB',
    'VND',
    'MYR',
    'IDR',
  ];

  late String _fromCurrency;
  late String _toCurrency;

  @override
  void initState() {
    super.initState();
    _fxFuture = FxRates.fetchRates();
    _fromCurrency = widget.initialFromCurrency?.toUpperCase() ?? 'EUR';
    _toCurrency = widget.initialToCurrency?.toUpperCase() ?? 'USD';

    if (_fromCurrency == _toCurrency) {
      _toCurrency = _fromCurrency == 'EUR' ? 'USD' : 'EUR';
    }
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  double get _inputAmount {
    final raw = _amountController.text.trim().replaceAll(',', '.');
    return double.tryParse(raw) ?? 0;
  }

  void _swapCurrencies() {
    setState(() {
      final temp = _fromCurrency;
      _fromCurrency = _toCurrency;
      _toCurrency = temp;
    });
  }

  void _setQuickAmount(num value) {
    setState(() {
      _amountController.text = value.toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Currency Converter'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              setState(() {
                _fxFuture = FxRates.fetchRates();
              });
            },
          ),
        ],
      ),
      body: FutureBuilder<Map<String, double>>(
        future: _fxFuture,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snap.hasError || !snap.hasData) {
            return _ConverterErrorState(
              onRetry: () {
                setState(() {
                  _fxFuture = FxRates.fetchRates();
                });
              },
            );
          }

          final rates = snap.data!;
          final converted = FxRates.convert(
            amount: _inputAmount,
            from: _fromCurrency,
            to: _toCurrency,
            eurRates: rates,
          );

          final fromPerOne = FxRates.convert(
            amount: 1,
            from: _fromCurrency,
            to: _toCurrency,
            eurRates: rates,
          );

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  gradient: LinearGradient(
                    colors: [
                      scheme.primaryContainer,
                      scheme.secondaryContainer,
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Quick currency conversion',
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Updated exchange rates for planning and budgeting.',
                      style: TextStyle(
                        color: Colors.grey[800],
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      '${currencySymbol(_toCurrency)} ${converted.toStringAsFixed(2)}',
                      style: textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${currencySymbol(_fromCurrency)} ${_inputAmount.toStringAsFixed(2)} $_fromCurrency = ${currencySymbol(_toCurrency)} ${converted.toStringAsFixed(2)} $_toCurrency',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      TextField(
                        controller: _amountController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Amount',
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _QuickAmountChip(
                            label: '100',
                            onTap: () => _setQuickAmount(100),
                          ),
                          _QuickAmountChip(
                            label: '500',
                            onTap: () => _setQuickAmount(500),
                          ),
                          _QuickAmountChip(
                            label: '1000',
                            onTap: () => _setQuickAmount(1000),
                          ),
                          _QuickAmountChip(
                            label: '2500',
                            onTap: () => _setQuickAmount(2500),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      DropdownButtonFormField<String>(
                        value: _fromCurrency,
                        decoration: const InputDecoration(
                          labelText: 'From',
                          border: OutlineInputBorder(),
                        ),
                        items: _currencies
                            .map(
                              (code) => DropdownMenuItem(
                                value: code,
                                child: Text('$code (${currencySymbol(code)})'),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value == null) return;
                          setState(() => _fromCurrency = value);
                        },
                      ),
                      const SizedBox(height: 12),
                      Center(
                        child: IconButton.filledTonal(
                          onPressed: _swapCurrencies,
                          icon: const Icon(Icons.swap_vert),
                        ),
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        value: _toCurrency,
                        decoration: const InputDecoration(
                          labelText: 'To',
                          border: OutlineInputBorder(),
                        ),
                        items: _currencies
                            .map(
                              (code) => DropdownMenuItem(
                                value: code,
                                child: Text('$code (${currencySymbol(code)})'),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value == null) return;
                          setState(() => _toCurrency = value);
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                elevation: 0,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Exchange rate',
                        style: TextStyle(fontWeight: FontWeight.w900),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '1 $_fromCurrency = ${fromPerOne.toStringAsFixed(4)} $_toCurrency',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Rates are refreshed online and cached for planning use.',
                        style: TextStyle(
                          color: Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                elevation: 0,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Helpful examples',
                        style: TextStyle(fontWeight: FontWeight.w900),
                      ),
                      const SizedBox(height: 12),
                      _ExampleRow(
                        label: 'Rent budget',
                        value: FxRates.convert(
                          amount: 1200,
                          from: 'EUR',
                          to: _toCurrency,
                          eurRates: rates,
                        ),
                        currencyCode: _toCurrency,
                      ),
                      _ExampleRow(
                        label: 'Groceries',
                        value: FxRates.convert(
                          amount: 300,
                          from: 'EUR',
                          to: _toCurrency,
                          eurRates: rates,
                        ),
                        currencyCode: _toCurrency,
                      ),
                      _ExampleRow(
                        label: 'Transport',
                        value: FxRates.convert(
                          amount: 75,
                          from: 'EUR',
                          to: _toCurrency,
                          eurRates: rates,
                        ),
                        currencyCode: _toCurrency,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _QuickAmountChip extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _QuickAmountChip({
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      label: Text(label),
      onPressed: onTap,
    );
  }
}

class _ExampleRow extends StatelessWidget {
  final String label;
  final double value;
  final String currencyCode;

  const _ExampleRow({
    required this.label,
    required this.value,
    required this.currencyCode,
  });

  @override
  Widget build(BuildContext context) {
    final symbol = currencySymbol(currencyCode);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Text(
            '$symbol ${value.toStringAsFixed(0)}',
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

class _ConverterErrorState extends StatelessWidget {
  final VoidCallback onRetry;

  const _ConverterErrorState({
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 40),
            const SizedBox(height: 12),
            const Text(
              'Could not load exchange rates.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: onRetry,
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}