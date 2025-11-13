import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../dynamic/dynamic_json_widgets.dart';
import '../cubit/endpoint_runner_cubit.dart';
import '../cubit/endpoint_runner_state.dart';

class EndpointRunnerPage extends StatelessWidget {
  const EndpointRunnerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final String baseUrl = _defaultBaseUrl();
    return Scaffold(
      appBar: AppBar(title: const Text('Dynamic Endpoint Runner')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                BlocBuilder<EndpointRunnerCubit, EndpointRunnerState>(
                  buildWhen: (prev, curr) => prev.path != curr.path,
                  builder: (BuildContext context, EndpointRunnerState state) {
                    return TextFormField(
                      key: ValueKey<String>(state.path),
                      initialValue: state.path,
                      decoration: const InputDecoration(
                        labelText: 'Path',
                        hintText: '/v1/cars or /v1/countries/1',
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (String value) => context.read<EndpointRunnerCubit>().setPath(value),
                      onFieldSubmitted: (_) => context
                          .read<EndpointRunnerCubit>()
                          .sendGet(baseUrl: baseUrl),
                    );
                  },
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: <Widget>[
                    ActionChip(
                      label: const Text('/v1/cars'),
                      onPressed: () =>
                          context.read<EndpointRunnerCubit>().setPath('/v1/cars'),
                    ),
                    ActionChip(
                      label: const Text('/v1/countries/1'),
                      onPressed: () => context
                          .read<EndpointRunnerCubit>()
                          .setPath('/v1/countries/1'),
                    ),
                    ActionChip(
                      label: const Text('/v1/users/1'),
                      onPressed: () =>
                          context.read<EndpointRunnerCubit>().setPath('/v1/users/1'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 44,
                  child: BlocBuilder<EndpointRunnerCubit, EndpointRunnerState>(
                    builder: (BuildContext context, EndpointRunnerState state) {
                      return ElevatedButton.icon(
                        onPressed: state.isLoading
                            ? null
                            : () => context.read<EndpointRunnerCubit>().sendGet(
                                baseUrl: baseUrl,
                              ),
                        icon: state.isLoading
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.play_arrow),
                        label: const Text('Send GET'),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: BlocBuilder<EndpointRunnerCubit, EndpointRunnerState>(
              builder: (BuildContext context, EndpointRunnerState state) {
                if (state.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state.errorMessage != null) {
                  final String err = state.errorMessage!;
                  final bool connectionRefused =
                      err.contains('Connection refused') ||
                      err.contains('Failed host lookup');
                  return SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(err, style: const TextStyle(color: Colors.red)),
                        if (connectionRefused) ...<Widget>[
                          const SizedBox(height: 12),
                          const Text(
                            'Tips:',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            '• Ensure backend is running on the target port (e.g. 8080).',
                          ),
                          const Text(
                            '• Android emulator: use http://10.0.2.2:8080 instead of http://localhost:8080.',
                          ),
                          const Text(
                            '• Physical device: use your machine’s LAN IP, e.g. http://192.168.x.x:8080.',
                          ),
                        ],
                      ],
                    ),
                  );
                }
                if (state.result == null) {
                  return const Center(child: Text('No response yet.'));
                }
                if (state.result is String) {
                  return SingleChildScrollView(
                    padding: const EdgeInsets.all(12),
                    child: SelectableText(state.result as String),
                  );
                }
                return DynamicResponseRenderer(response: state.result);
              },
            ),
          ),
        ],
      ),
    );
  }
}

String _defaultBaseUrl() {
  try {
    if (Platform.isAndroid) {
      return 'http://10.0.2.2:8080';
    }
    if (Platform.isMacOS) {
      return 'http://localhost:8080';
    }
  } catch (_) {}
  return 'http://localhost:8080';
}
