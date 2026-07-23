import 'package:flutter/material.dart';
import '../../../core/data/data_service.dart';

class ExperienceScreen extends StatelessWidget {
  const ExperienceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<dynamic>>(
      future: DataService.experience(),
      builder: (c, snap) {
        if (!snap.hasData) return const Center(child: CircularProgressIndicator());
        final items = snap.data!;
        return SafeArea(
          child: ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (_, i) {
              final e = items[i] as Map<String, dynamic>;
              final bullets = (e['bullets'] as List).cast<String>();
              return Card(
                child: ExpansionTile(
                  shape: const Border(),
                  title: Text(e['company'], style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text('${e['title']} · ${e['startDate']} — ${e['endDate']}'),
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: bullets.map((b) => Padding(padding: const EdgeInsets.only(bottom: 6), child: Text('• $b'))).toList(),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
