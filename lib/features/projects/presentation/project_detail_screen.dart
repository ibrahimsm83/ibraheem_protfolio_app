import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/theme/app_theme.dart';

class ProjectDetailScreen extends StatelessWidget {
  final Map<String, dynamic> project;
  const ProjectDetailScreen({super.key, required this.project});

  Future<void> _open(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final tech = (project['tech'] as List).cast<String>();
    final resp = (project['responsibilities'] as List? ?? []).cast<String>();
    final feats = (project['features'] as List? ?? []).cast<String>();
    final results = (project['results'] as List? ?? []).cast<String>();
    return Scaffold(
      appBar: AppBar(title: Text(project['name'])),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(project['category'], style: const TextStyle(color: AppTheme.accent, letterSpacing: 2, fontSize: 12)),
          const SizedBox(height: 8),
          Text(project['name'], style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text(project['tagline'], style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 20),
          _Section('Overview', child: Text(project['overview'])),
          _Section('Problem', child: Text(project['problem'])),
          _Section('Solution', child: Text(project['solution'])),
          _Section('My Role', child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(project['role'] ?? '', style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              ...resp.map((r) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Text('• $r'),
                  )),
            ],
          )),
          _Section('Architecture', child: Text(project['architecture'] ?? '')),
          _Section('Technologies', child: Wrap(
            spacing: 6,
            runSpacing: 6,
            children: tech.map((t) => Chip(label: Text(t, style: const TextStyle(fontSize: 12)))).toList(),
          )),
          _Section('Key Features', child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: feats.map((f) => Padding(padding: const EdgeInsets.only(bottom: 6), child: Text('• $f'))).toList(),
          )),
          if (results.isNotEmpty)
            _Section('Results & Impact', child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: results.map((r) => Padding(padding: const EdgeInsets.only(bottom: 6), child: Text('• $r'))).toList(),
            )),
          const SizedBox(height: 16),
          Wrap(spacing: 10, children: [
            if ((project['playStore'] as String?)?.isNotEmpty ?? false)
              OutlinedButton.icon(
                onPressed: () => _open(project['playStore']),
                icon: const Icon(Icons.play_arrow),
                label: const Text('Google Play'),
              ),
            if ((project['appStore'] as String?)?.isNotEmpty ?? false)
              OutlinedButton.icon(
                onPressed: () => _open(project['appStore']),
                icon: const Icon(Icons.apple),
                label: const Text('App Store'),
              ),
          ]),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final Widget child;
  const _Section(this.title, {required this.child});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}
