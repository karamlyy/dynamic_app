import 'package:equatable/equatable.dart';

class EndpointRunnerState extends Equatable {
  const EndpointRunnerState({
    required this.path,
    required this.isLoading,
    this.result,
    this.errorMessage,
  });

  final String path;
  final bool isLoading;
  final dynamic result;
  final String? errorMessage;

  EndpointRunnerState copyWith({
    String? path,
    bool? isLoading,
    dynamic result,
    String? errorMessage,
    bool clearResult = false,
    bool clearError = false,
  }) {
    return EndpointRunnerState(
      path: path ?? this.path,
      isLoading: isLoading ?? this.isLoading,
      result: clearResult ? null : (result ?? this.result),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => <Object?>[path, isLoading, result, errorMessage];
}


