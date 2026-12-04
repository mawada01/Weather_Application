class Registrationmodel {
  String message;
  bool status;

  Registrationmodel({required this.message, required this.status});

  factory Registrationmodel.FromJson(Map<String, dynamic> json) {
    return Registrationmodel(
      message: json["message"] ?? " ",
      status: json["status"] ?? false,
    );
  }
}
