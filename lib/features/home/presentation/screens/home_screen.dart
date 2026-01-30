import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Driver Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => context.push('/history'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Driver Info Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    const CircleAvatar(radius: 30, child: Icon(Icons.person, size: 30)),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('John Doe', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        Text('+1 234 567 8900'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            // Main Actions
            SizedBox(
              width: double.infinity,
              height: 120,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.play_circle_fill, size: 32),
                label: const Text('START TRIP', style: TextStyle(fontSize: 20)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                ),
                onPressed: () => context.push('/start-trip'),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 80,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.stop_circle_outlined, size: 32),
                label: const Text('END ACTIVE TRIP'),
                onPressed: () => context.push('/end-trip'),
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
