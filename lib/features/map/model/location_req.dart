class LocationCreateReq {
  final double lat;
  final double lng;

  final String route;
  final String neighborhood;
  final String village;
  final String city;
  final String state;
  final String country;

  LocationCreateReq(this.lat, this.lng, this.route, this.neighborhood,
      this.village, this.city, this.state, this.country);

  Map<String, dynamic> toJson() => {
        'lat': lat,
        'lng': lng,
        'route': route,
        'neighborhood': neighborhood,
        'village': village,
        'city': city,
        'state': state,
        'country': country,
      };
}
