class LocationCreateReq {
  final double lat;
  final double lng;

  final String city;
  final String state;
  final String country;

  LocationCreateReq(this.lat, this.lng, this.city, this.state, this.country);

  Map<String, dynamic> toJson() => {
        'lat': lat,
        'lng': lng,
        'city': city,
        'state': state,
        'country': country,
      };
}
