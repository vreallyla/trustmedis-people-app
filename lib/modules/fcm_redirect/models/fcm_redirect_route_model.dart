class FcmRedirectRouteModel {
  final String route;
  final Map<String, String?> params;

  FcmRedirectRouteModel({
    required this.route,
    this.params = const {},
  });
}
