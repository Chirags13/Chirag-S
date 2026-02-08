import 'package:flutter/material.dart';

void main() {
  runApp(const SafetyDashboardApp());
}

class SafetyDashboardApp extends StatelessWidget {
  const SafetyDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Safety Dashboard',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const SafetyDashboardPage(),
    );
  }
}

class SafetyDashboardPage extends StatelessWidget {
  const SafetyDashboardPage({super.key});

  static const _cards = [
    (
      'LDRA',
      'Run static analysis and coding standard checks (MISRA/CERT).',
      Icons.rule_folder,
    ),
    (
      'VectorCAST',
      'Generate unit tests and measure branch/function coverage.',
      Icons.analytics_outlined,
    ),
    (
      'Flutter CI',
      'Execute widget tests and build mobile artifacts in CI.',
      Icons.phone_android,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Safety-Critical Delivery Dashboard'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Pipeline health',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            const Text(
              'Track Flutter app quality together with LDRA and VectorCAST validation.',
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemCount: _cards.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final card = _cards[index];
                  return Card(
                    child: ListTile(
                      leading: Icon(card.$3, size: 32),
                      title: Text(card.$1),
                      subtitle: Text(card.$2),
                      trailing: const Icon(Icons.chevron_right),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
