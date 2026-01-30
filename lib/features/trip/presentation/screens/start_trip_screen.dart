import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class StartTripScreen extends ConsumerStatefulWidget {
  const StartTripScreen({super.key});

  @override
  ConsumerState<StartTripScreen> createState() => _StartTripScreenState();
}

class _StartTripScreenState extends ConsumerState<StartTripScreen> {
  String? _selectedVehicle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Start New Trip')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Select Vehicle'),
              items: ['Vehicle A', 'Vehicle B', 'Vehicle C']
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (val) => setState(() => _selectedVehicle = val),
            ),
            const SizedBox(height: 24),
            // Odometer Capture Section
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: InkWell(
                onTap: () {
                  // TODO: Open Camera
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.camera_alt, size: 48, color: Colors.grey),
                    SizedBox(height: 8),
                    Text('Tap to Capture Odometer'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Card(
              child: ListTile(
                leading: Icon(Icons.location_on),
                title: Text('GPS Location'),
                subtitle: Text('Fetching...'),
                trailing: CircularProgressIndicator(),
              ),
            ),
            constSpacer(),
            ElevatedButton(
              onPressed: () {
                // TODO: Submit Start Trip
                context.pop();
              },
              child: const Text('START TRIP'),
            ),
          ],
        ),
      ),
    );
  }
}

// Simple spacer helper since I missed importing it or a method, actually I'll just use Expanded or const SizedBox
class _Spacer extends StatelessWidget {
  @override
  Widget build(BuildContext context) => const Expanded(child: SizedBox());
}
Widget constSpacer() => const Expanded(child: SizedBox());
