import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app_state.dart';
import '../data/countries.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _step = 0;

  final _nameCtrl = TextEditingController();
  Locale _locale = const Locale('en');
  String _currency = 'EUR';
  Country _country = countries.first;

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();

    final title = switch (_step) {
      0 => 'Welcome 👋',
      1 => 'Choose your language',
      2 => 'Choose your currency',
      _ => 'Pick a country',
    };

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              Text(
                'Expat Life',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 6),
              Text(
                title,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 16),

              _progress(),

              const SizedBox(height: 16),

              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: _stepBody(app),
                ),
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  TextButton(
                    onPressed: _step == 0 ? null : () => setState(() => _step--),
                    child: const Text('Back'),
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () => _next(app),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    child: Text(_step == 3 ? 'Finish' : 'Next'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _progress() {
    return Row(
      children: List.generate(4, (i) {
        final active = i <= _step;
        return Expanded(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            height: 6,
            margin: EdgeInsets.only(right: i == 3 ? 0 : 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(99),
              color: active ? Colors.teal : Colors.black12,
            ),
          ),
        );
      }),
    );
  }

  Widget _card({required Widget child}) {
    return Card(
      elevation: 0,
      color: Colors.teal.withOpacity(0.06),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: child,
      ),
    );
  }

  Widget _stepBody(AppState app) {
    switch (_step) {
      case 0:
        return _card(
          child: Column(
            key: const ValueKey('step0'),
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'What should we call you?',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _nameCtrl,
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(
                  hintText: 'e.g. Angela',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'You can change this later in Profile.',
                style: TextStyle(color: Colors.black54),
              ),
            ],
          ),
        );

      case 1:
        return _card(
          child: Column(
            key: const ValueKey('step1'),
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Language', style: TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 10),
              DropdownButtonFormField<Locale>(
                value: _locale,
                items: const [
                  DropdownMenuItem(value: Locale('en'), child: Text('English')),
                  DropdownMenuItem(value: Locale('pt'), child: Text('Português')),
                  DropdownMenuItem(value: Locale('es'), child: Text('Español')),
                  DropdownMenuItem(value: Locale('fr'), child: Text('Français')),
                  DropdownMenuItem(value: Locale('de'), child: Text('Deutsch')),
                  DropdownMenuItem(value: Locale('it'), child: Text('Italiano')),
                ],
                onChanged: (v) => setState(() => _locale = v ?? const Locale('en')),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'This sets the app locale. (Translations can be added next.)',
                style: TextStyle(color: Colors.black54),
              ),
            ],
          ),
        );

      case 2:
        return _card(
          child: Column(
            key: const ValueKey('step2'),
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Currency', style: TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: _currency,
                items: const [
                  DropdownMenuItem(value: 'EUR', child: Text('EUR (€)')),
                  DropdownMenuItem(value: 'USD', child: Text(r'USD ($)')),
                  DropdownMenuItem(value: 'GBP', child: Text('GBP (£)')),
                  DropdownMenuItem(value: 'ZAR', child: Text('ZAR (R)')),
                  DropdownMenuItem(value: 'AED', child: Text('AED (د.إ)')),
                ],
                onChanged: (v) => setState(() => _currency = v ?? 'EUR'),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'This is your preferred display currency (conversion can be added later).',
                style: TextStyle(color: Colors.black54),
              ),
            ],
          ),
        );

      default:
        return _card(
          child: Column(
            key: const ValueKey('step3'),
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Country', style: TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 10),
              DropdownButtonFormField<Country>(
                value: _country,
                items: countries
                    .map((c) => DropdownMenuItem(
                          value: c,
                          child: Text('${c.flag} ${c.name}'),
                        ))
                    .toList(),
                onChanged: (v) => setState(() => _country = v ?? countries.first),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'You can change this anytime from Home.',
                style: TextStyle(color: Colors.black54),
              ),
            ],
          ),
        );
    }
  }

  Future<void> _next(AppState app) async {
    if (_step == 0) {
      final name = _nameCtrl.text.trim();
      if (name.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please enter your name (or any nickname).')),
        );
        return;
      }
      app.setDisplayName(name);
    }

    if (_step == 1) {
      app.setLocale(_locale);
    }

    if (_step == 2) {
      app.setCurrencyCode(_currency);
    }

    if (_step == 3) {
      app.setCountry(_country);
      await app.finishOnboarding();
      return;
    }

    setState(() => _step++);
  }
}