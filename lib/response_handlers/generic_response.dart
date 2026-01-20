class GenericResponse {
  bool? status;
  String? error;
  String? message;

  GenericResponse.withSuccess(this.status, this.message);

  GenericResponse.withError(this.status, this.error);
}
