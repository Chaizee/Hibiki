import 'package:equatable/equatable.dart';

/// Base sealed failure hierarchy for the domain layer.
sealed class Failure extends Equatable {
  const Failure(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  List<Object?> get props => [message, cause];
}

final class DatabaseFailure extends Failure {
  const DatabaseFailure(super.message, {super.cause});
}

final class AudioFailure extends Failure {
  const AudioFailure(super.message, {super.cause});
}

final class ModelInferenceFailure extends Failure {
  const ModelInferenceFailure(super.message, {super.cause});
}

final class NetworkFailure extends Failure {
  const NetworkFailure(super.message, {super.cause});
}

final class ValidationFailure extends Failure {
  const ValidationFailure(super.message, {super.cause});
}
