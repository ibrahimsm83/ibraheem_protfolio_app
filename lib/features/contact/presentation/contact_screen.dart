import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/data/data_service.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  Future<void> _open(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>>(
      future: DataService.profile(),
      builder: (c, snap) {
        if (!snap.hasData) return const Center(child: CircularProgressIndicator());
        final p = snap.data!;
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Contact', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 24),
                _tile(context, Icons.mail_outline, p['email'], () => _open('mailto:${p['email']}')),
                _tile(context, Icons.phone_outlined, p['phone'], () => _open('tel:${(p['phone'] as String).replaceAll(' ', '')}')),
                _tile(context, Icons.link, 'LinkedIn', () => _open(p['linkedin'])),
                _tile(context, Icons.code, 'GitHub', () => _open(p['github'])),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _tile(BuildContext c, IconData i, String t, VoidCallback onTap) {
    return Card(
      child: ListTile(leading: Icon(i), title: Text(t), trailing: const Icon(Icons.arrow_outward), onTap: onTap),
    );
  }
}
