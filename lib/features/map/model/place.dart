class Place {
  final String _id;
  final String name;
  final bool isCity;
  final String country;
  final double lat;
  final double lng;
  final int clickCount;

  Place(String id, this.name, this.isCity, this.country, this.lat, this.lng,
      this.clickCount)
      : _id = id;

  String get id => _id;

  // @override
  // Map<String, dynamic> toJson() => {
  //       '_id': _id,
  //       'city': city,
  //       'country': country,
  //       'lat': lat,
  //       'lng': lng,
  //       'click_count': clickCount;
  //     };
}
