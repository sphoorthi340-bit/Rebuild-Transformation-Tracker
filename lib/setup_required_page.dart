import 'package:flutter/material.dart';

class SetupRequiredPage extends StatelessWidget {
  const SetupRequiredPage({super.key, this.initializationFailed = false});
  final bool initializationFailed;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Project Rebuild')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                initializationFailed
                    ? 'Firebase could not start'
                    : 'Local setup required',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              const Text(
                'No Firebase session has been opened. Configure your intended development project using the README before using account or tracking features.',
              ),
              const SizedBox(height: 12),
              const Text(
                'You can build this screen and run local tests without an account. Project configuration and service validation require owner review.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
