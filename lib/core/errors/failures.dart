import 'package:equatable/equatable.dart';

/// Base class para todos os erros/falhas da aplicação
abstract class Failure extends Equatable {
  const Failure({required this.message, this.code});

  final String message;
  final int? code;

  @override
  List<Object?> get props => [message, code];
}

/// Erro de servidor
class ServerFailure extends Failure {
  const ServerFailure({required super.message, super.code});
}

/// Erro de cache/storage local
class CacheFailure extends Failure {
  const CacheFailure({required super.message, super.code});
}

/// Erro de rede/conectividade
class NetworkFailure extends Failure {
  const NetworkFailure({required super.message, super.code});
}

/// Erro de validação
class ValidationFailure extends Failure {
  const ValidationFailure({required super.message, super.code});
}

/// Erro de autenticação
class AuthFailure extends Failure {
  const AuthFailure({required super.message, super.code});
}

/// Erro genérico/desconhecido
class UnknownFailure extends Failure {
  const UnknownFailure({required super.message, super.code});
}
