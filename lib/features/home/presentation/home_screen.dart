import 'package:flutter/material.dart';
import '../../../core/data/data_service.dart';
import '../../../core/theme/app_theme.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;
  const HomeScreen({super.key, required this.onToggleTheme, required this.themeMode});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>>(
      future: DataService.profile(),
      builder: (context, snap) {
        if (!snap.hasData) return const Center(child: CircularProgressIndicator());
        final p = snap.data!;
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(p['title'], style: const TextStyle(fontSize: 12, letterSpacing: 2, color: AppTheme.accent)),
                      IconButton(
                        onPressed: onToggleTheme,
                        icon: Icon(themeMode == ThemeMode.dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(p['name'], style: Theme.of(context).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 12),
                  Text(p['tagline'], style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 24),
                  _StatsRow(profile: p),
                  const SizedBox(height: 24),
                  Text(p['summary']),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _StatsRow extends StatelessWidget {
  final Map<String, dynamic> profile;
  const _StatsRow({required this.profile});
  @override
  Widget build(BuildContext context) {
    final stats = [
      ['${profile['yearsExperience']} yrs', 'Experience'],
      [profile['totalDownloads'], 'Downloads'],
      [profile['publishedApps'], 'Apps'],
    ];
    return Row(
      children: stats
          .map((s) => Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(s[0], style: const TextStyle(color: AppTheme.accent, fontSize: 18, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 4),
                        Text(s[1], style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                  ),
                ),
              ))
          .toList(),
    );
  }
}
