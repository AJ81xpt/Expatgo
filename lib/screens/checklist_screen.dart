import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app_state.dart';

class ChecklistScreen extends StatelessWidget {
  const ChecklistScreen({super.key});

  double _progress(AppState app) {
    final country = app.selectedCountry;
    final tasks = app.tasksForCountry(country.code);

    if (tasks.isEmpty) return 0;

    final doneCount =
        tasks.where((task) => app.isDone(country.code, task)).length;

    return doneCount / tasks.length;
  }

  String _progressText(double progress) {
    final percent = (progress * 100).round();

    if (percent < 20) return 'Just getting started';
    if (percent < 40) return 'Planning mode';
    if (percent < 60) return 'Packing things together';
    if (percent < 80) return 'Almost move-ready';
    if (percent < 100) return 'Final stretch';
    return 'Ready for takeoff';
  }

  String _progressMessage(double progress) {
    final percent = (progress * 100).round();

    if (percent < 20) {
      return 'Your relocation plan is still taking shape. Start with the big essentials first.';
    }
    if (percent < 40) {
      return 'Good start. You’ve moved beyond dreaming and into active planning.';
    }
    if (percent < 60) {
      return 'Nice momentum. You’re building a real move plan now.';
    }
    if (percent < 80) {
      return 'You’re getting close. Most of the important groundwork is already underway.';
    }
    if (percent < 100) {
      return 'Very nearly there. A few more tasks and this move will feel real.';
    }
    return 'Amazing — your relocation checklist is complete and you look ready for the next stage.';
  }

  String _mascotTitle(double progress) {
    if (progress < 0.2) return 'Dreaming Explorer';
    if (progress < 0.4) return 'Route Planner';
    if (progress < 0.6) return 'Suitcase Starter';
    if (progress < 0.8) return 'Almost There';
    return 'Takeoff Ready';
  }

  String _mascotAsset(double progress) {
    if (progress < 0.2) return 'assets/mascot/explorer.png';
    if (progress < 0.4) return 'assets/mascot/planner.png';
    if (progress < 0.6) return 'assets/mascot/packing.png';
    if (progress < 0.8) return 'assets/mascot/almost.png';
    return 'assets/mascot/ready.png';
  }

  Color _mascotColor(double progress, ColorScheme scheme) {
    if (progress < 0.2) return scheme.primary;
    if (progress < 0.4) return scheme.tertiary;
    if (progress < 0.6) return scheme.secondary;
    if (progress < 0.8) return scheme.primary;
    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final country = app.selectedCountry;
    final tasks = app.tasksForCountry(country.code);
    final progress = _progress(app);
    final percent = (progress * 100).round();
    final remaining =
        tasks.where((task) => !app.isDone(country.code, task)).toList();
    final done = tasks.where((task) => app.isDone(country.code, task)).length;
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final mascotColor = _mascotColor(progress, scheme);
    final mascotPath = _mascotAsset(progress);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Move Readiness'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              gradient: LinearGradient(
                colors: [
                  scheme.primaryContainer,
                  scheme.secondaryContainer,
                ],
              ),
            ),
            child: Column(
              children: [
                Container(
                  width: 118,
                  height: 118,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.78),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    child: Image.asset(
                      mascotPath,
                      key: ValueKey(mascotPath),
                      height: 76,
                      errorBuilder: (_, __, ___) {
                        return Icon(
                          Icons.luggage_outlined,
                          size: 50,
                          color: mascotColor,
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  _mascotTitle(progress),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: mascotColor,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '$percent%',
                  style: const TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.w900,
                    height: 1,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  _progressText(progress),
                  style: TextStyle(
                    color: scheme.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 14,
                    backgroundColor: Colors.white.withOpacity(0.5),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  _progressMessage(progress),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: [
                    _MiniStatPill(text: '${country.flag} ${country.name}'),
                    _MiniStatPill(text: '$done / ${tasks.length} done'),
                    _MiniStatPill(text: '${remaining.length} left'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Checklist',
            style: textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 10),
          if (tasks.isEmpty)
            Card(
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'No checklist tasks available yet for ${country.name}.',
                  style: TextStyle(color: Colors.grey[700]),
                ),
              ),
            )
          else
            ...tasks.map((task) {
              final done = app.isDone(country.code, task);

              return Card(
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 10),
                child: CheckboxListTile(
                  value: done,
                  dense: false,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  title: Text(
                    task,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      decoration: done ? TextDecoration.lineThrough : null,
                      color: done ? Colors.grey[600] : null,
                    ),
                  ),
                  subtitle: Text(
                    done ? 'Completed' : 'Still to do',
                    style: TextStyle(
                      color: done ? Colors.green[700] : Colors.grey[700],
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onChanged: (_) {
                    app.toggleTaskDone(country.code, task);
                  },
                ),
              );
            }),
          const SizedBox(height: 24),
          if (remaining.isNotEmpty) ...[
            Text(
              'Next focus',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 10),
            Card(
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  remaining.first,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _MiniStatPill extends StatelessWidget {
  final String text;

  const _MiniStatPill({
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.65),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}