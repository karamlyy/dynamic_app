import 'endpoint_remote_data_source.dart';

class EndpointRepository {
  const EndpointRepository({required this.remote});

  final EndpointRemoteDataSource remote;

  Future<dynamic> fetch(String baseUrl, String path) {
    return remote.get(baseUrl, path);
  }
}


