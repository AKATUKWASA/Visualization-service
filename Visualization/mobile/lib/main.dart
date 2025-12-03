import 'package:flutter/material.dart';
import 'config.dart';
import 'api.dart';

void main() {
  runApp(const VisualizationApp());
}

class VisualizationApp extends StatelessWidget {
  const VisualizationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Visualization Mobile',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Visualization Mobile'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Dashboards',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Backend: $apiBaseUrl',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: FutureBuilder<List<DashboardSummary>>(
                future: fetchDashboards(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Text(
                      'Error: ${snapshot.error}',
                      style:
                          const TextStyle(color: Colors.redAccent, fontSize: 14),
                    );
                  }
                  final dashboards = snapshot.data ?? [];
                  if (dashboards.isEmpty) {
                    return const Text('No dashboards found.');
                  }
                  return ListView.builder(
                    itemCount: dashboards.length,
                    itemBuilder: (context, index) {
                      final d = dashboards[index];
                      return ListTile(
                        title: Text(d.title),
                        subtitle: d.slug != null ? Text(d.slug!) : null,
                        trailing: d.published
                            ? const Icon(Icons.check_circle,
                                color: Colors.green, size: 18)
                            : const Icon(Icons.visibility_off,
                                color: Colors.grey, size: 18),
                      );
                    },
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


