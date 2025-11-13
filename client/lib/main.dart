import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'di/injection.dart';
import 'features/endpoint_runner/presentation/cubit/endpoint_runner_cubit.dart';
import 'features/endpoint_runner/presentation/pages/endpoint_runner_page.dart';

void main() {
  setupDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: <BlocProvider<dynamic>>[
        BlocProvider<EndpointRunnerCubit>(
          create: (_) => getIt<EndpointRunnerCubit>(),
        ),
      ],
      child: MaterialApp(
        title: 'Dynamic App',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const EndpointRunnerPage(),
      ),
    );
  }
}
