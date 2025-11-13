import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/endpoint_repository.dart';
import 'endpoint_runner_state.dart';

class EndpointRunnerCubit extends Cubit<EndpointRunnerState> {
  EndpointRunnerCubit({required this.repository})
    : super(
        const EndpointRunnerState(
          path: '/v1/cars',
          isLoading: false,
          result: null,
          errorMessage: null,
        ),
      );

  final EndpointRepository repository;

  void setPath(String path) {
    emit(state.copyWith(path: path));
  }

  Future<void> sendGet({required String baseUrl}) async {
    emit(state.copyWith(isLoading: true, clearError: true, clearResult: true));
    try {
      final dynamic res = await repository.fetch(baseUrl, state.path);
      emit(state.copyWith(isLoading: false, result: res));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }
}
