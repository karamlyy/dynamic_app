import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import '../features/endpoint_runner/data/endpoint_remote_data_source.dart';
import '../features/endpoint_runner/data/endpoint_repository.dart';
import '../features/endpoint_runner/presentation/cubit/endpoint_runner_cubit.dart';

final GetIt getIt = GetIt.instance;

void setupDependencies() {
  if (getIt.isRegistered<http.Client>()) {
    return;
  }
  getIt
    ..registerLazySingleton<http.Client>(() => http.Client())
    ..registerLazySingleton<EndpointRemoteDataSource>(
      () => EndpointRemoteDataSource(httpClient: getIt()),
    )
    ..registerLazySingleton<EndpointRepository>(
      () => EndpointRepository(remote: getIt()),
    )
    ..registerFactory<EndpointRunnerCubit>(
      () => EndpointRunnerCubit(repository: getIt()),
    );
}

