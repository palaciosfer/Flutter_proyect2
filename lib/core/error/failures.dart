

abstract class Failure {
  final String mensaje;

  Failure(this.mensaje);
}

class ServerFailure extends Failure {
  ServerFailure(String mensaje) : super(mensaje);
}

class NetworkFailure extends Failure {
  NetworkFailure(String mensaje) : super(mensaje);
}

class GeneralFailure extends Failure {
  GeneralFailure(String mensaje) : super(mensaje);
}