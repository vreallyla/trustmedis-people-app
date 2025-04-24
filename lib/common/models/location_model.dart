import 'package:geolocator/geolocator.dart';

class LocationDetailModel {
  String title;
  String detail;

  LocationDetailModel(this.title, this.detail);
}

class LocationModel {
  final Position location;
  final LocationDetailModel detail;
  final bool isMock;

  LocationModel(this.location, this.detail, this.isMock);
}
