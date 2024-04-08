import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui';

import 'package:flutter_cache_manager/file.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:http/http.dart' as http;

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:custom_info_window/custom_info_window.dart';
import 'package:travelers_companion/features/map/components/gallery_modal.dart';
import 'package:travelers_companion/features/map/components/search_bar.dart';
import 'package:travelers_companion/global/components/buttons/badge_button.dart';

import '../components/info_window.dart';

class CustomMarker {
  static Future<Marker?> buildMarkerFromUrl({
    required String id,
    required String url,
    required LatLng position,
    int? width,
    int? height,
    Offset offset = const Offset(0.5, 0.5),
    VoidCallback? onTap,
  }) async {
    var icon = await getIconFromUrl(
      url,
      height: height,
      width: width,
    );

    if (icon == null) return null;

    return Marker(
      markerId: MarkerId(id),
      position: position,
      icon: icon,
      anchor: offset,
      onTap: onTap,
    );
  }

  static Future<BitmapDescriptor?> getIconFromUrl(
    String url, {
    int? width,
    int? height,
  }) async {
    Uint8List? bytes = await getBytesFromUrl(url, height: height, width: width);

    if (bytes == null) return null;

    return BitmapDescriptor.fromBytes(bytes);
  }

  static Future<Uint8List?> getBytesFromUrl(
    String url, {
    int? width,
    int? height,
  }) async {
    // Modify this as needed, but you need caching unless you're displaying just a few markers.
    var cache = CacheManager(Config(
      "markers",
      stalePeriod: const Duration(days: 7),
    ));

    File file = await cache.getSingleFile(url);

    Uint8List bytes = await file.readAsBytes();

    return resizeImageFromBytes(bytes, width: width, height: height);
  }

  static Future<Uint8List?> resizeImageFromBytes(
    Uint8List bytes, {
    int? width,
    int? height,
  }) async {
    var codec = await instantiateImageCodec(bytes,
        targetWidth: width, targetHeight: height);
    FrameInfo fi = await codec.getNextFrame();
    ByteData? data = await fi.image.toByteData(format: ImageByteFormat.png);

    return data?.buffer.asUint8List();
  }
}

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  _MapState createState() => _MapState();
}

class _MapState extends State<MapScreen> {
  late GoogleMapController mapController;
  final CustomInfoWindowController _customInfoWindowController =
      CustomInfoWindowController();

  final LatLng _center = const LatLng(45.521563, -122.677433);

  double _zoomLevel = 11.0;

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
    _customInfoWindowController.googleMapController = controller;
  }

  final Set<Marker> _markers = {};

  bool _showGallery = false;

  @override
  void initState() {
    super.initState();
    _loadMarkers();
  }

  double _modalWidth = 0.0;
  double _modalHeight = 0.0;

  void showModal() {
    setState(() {
      _showGallery = true;
      _modalWidth = MediaQuery.of(context).size.width;
      _modalHeight = 240;
    });
  }

  void closeModal() {
    setState(() {
      _showGallery = false;
      _modalWidth = 0;
      _modalHeight = 0;
    });
  }

  void changePosition(double x, double y) {
    mapController.animateCamera(CameraUpdate.newLatLngZoom(LatLng(x, y), 11));
  }

  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _customInfoWindowController.dispose();
    super.dispose();
  }

  getAddressFromLatLng(context, double lat, double lng) async {
    String mapApiKey = 'YOUR-GOOGLE-MAP-API-KEY-HERE';
    String _host = 'https://maps.google.com/maps/api/geocode/json';
    final url = '$_host?key=$mapApiKey&language=en&latlng=$lat,$lng';
    if (lat != null && lng != null) {
      var response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        // data 추출하는 클래스 생성
        Map<String, dynamic> data = jsonDecode(response.body);
        // 줌 단계 확인 가능한가?
        // print('data === ${data["results"].toString()}');

        dynamic _addressComponents = data["results"]![0]["address_components"];

        // 1 - city, 2 - 행정동, 3 - 도시(행정구), 4 - 국가
        // data["results"][0][0] - plus_code
        // data["results"][0][1]["long_name"] - locality, political (Corona)
        // data["results"][0][2]["long_name"] - 행정구역 2레벨 (Riverside Country)
        // data["results"][0][3]["long_name"] - 행정구역 1레벨 (Califonia)
        // data["results"][0][4]["long_name"] - 국가
        if (_zoomLevel >= 9.0) {
          print("data ==== ${_addressComponents[1]['long_name']}");
        } else if (_zoomLevel >= 5.0) {
          print("data ==== ${_addressComponents[2]['long_name']}");
        } else if (_zoomLevel >= 3.5) {
          print("data ==== ${_addressComponents[3]['long_name']}");
        } else {
          // 나라는 없을때도 있는듯?
          try {
            print("data ==== ${_addressComponents[4]['long_name']}");
          } catch (e) {
            print("data ==== ${_addressComponents[0]['long_name']}");
          }
        }
        return _addressComponents;
      } else
        return null;
    } else
      return null;
  }

  void _onAddMarkerButtonPressed(LatLng latlang) {
    // 위치 정보 가져오기
    print(getAddressFromLatLng(context, latlang.latitude, latlang.longitude)
        .toString());
    LatLng _latLng = latlang;
    _customInfoWindowController.addInfoWindow!(
      InfoWindowComp(controller: _customInfoWindowController),
      _latLng,
    );
    setState(() {
      _markers.add(
        Marker(
          markerId: MarkerId(_latLng.toString()),
          position: _latLng,
          onTap: () {
            print(_latLng.toString());
            _customInfoWindowController.addInfoWindow!(
              InfoWindowComp(controller: _customInfoWindowController),
              _latLng,
            );
          },
          consumeTapEvents: true,
        ),
      );
    });
  }

  Future<void> _loadMarkers() async {
    // Replace 'locations' with your list of locations containing image URLs
    List<Location> locations = [
      Location(
          id: '1',
          name: 'Location 1',
          imageUrl: 'https://picsum.photos/480',
          latitude: 37.7749,
          longitude: -122.4194),
      Location(
          id: '2',
          name: 'Location 2',
          imageUrl: 'https://picsum.photos/481',
          latitude: 37.6841,
          longitude: -122.4109),
      // Add more locations as needed
    ];

    List<Marker> customMarkers = await Future.wait(
      locations.map(
        (location) async => await CustomMarker.buildMarkerFromUrl(
          id: location.id,
          url: location.imageUrl,
          position: LatLng(location.latitude, location.longitude),
          width: 100,
          onTap: () {
            // Handle marker tap event here
          },
        ).then((value) => value!),
      ),
    );

    setState(() {
      _markers.addAll(customMarkers.where((marker) => marker != null));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      floatingActionButton: Visibility(
        visible: !_showGallery,
        child: FloatingActionButton(
          onPressed: showModal,
          backgroundColor: Color(0xFFFEFEFE),
          foregroundColor: Color(0xFFF14567),
          child: Icon(
            Icons.photo_camera_back_rounded,
            size: 36.0,
          ),
        ),
      ),
      body: Stack(
        children: [
          GoogleMap(
            onMapCreated: _onMapCreated,
            initialCameraPosition: CameraPosition(
              target: _center,
              zoom: _zoomLevel,
            ),
            onTap: (latlang) {
              _customInfoWindowController.hideInfoWindow!();
              if (_markers.isNotEmpty) {
                _markers.clear();
              }
              _onAddMarkerButtonPressed(latlang);
            },
            onCameraMove: (position) {
              setState(() {
                _zoomLevel = position.zoom;
              });
              _customInfoWindowController.onCameraMove!();
            },
            markers: _markers, // 사진첩에 올라온 것 포함 -> 갤러리 상세로 이동
            zoomControlsEnabled: false,
          ),
          CustomInfoWindow(
            controller: _customInfoWindowController,
            width: MediaQuery.of(context).size.width / 1.7,
            height: 136,
            offset: 50,
          ),
          Padding(
            padding: EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SearchComp(changeLocation: changePosition),
                Row(
                  children: [
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.all(5.0),
                      controller: _scrollController,
                      child: Row(children: [
                        BadgeButtonComp(
                          icon: Icons.holiday_village,
                          label: '서울',
                          iconColor: Color(0xFF222222),
                          onPressed: () {
                            changePosition(37.715133, 126.734086);
                          },
                        ),
                        SizedBox(width: 5.0),
                        Badge(
                          backgroundColor: Color(0XFFFEFEFE),
                          textColor: Color(0XFF222222),
                          label: Row(
                            children: const [
                              Icon(Icons.holiday_village),
                              Text('아시아나')
                            ],
                          ),
                          largeSize: 28.0,
                        ),
                      ]),
                    ),

                    SizedBox(width: 10.0),
                    // 길이가 짧으면 사라지게? 굳이..?
                    TextButton(
                      onPressed: () {
                        _scrollController.animateTo(
                            _scrollController.offset + 400.0,
                            duration: Duration(seconds: 1),
                            curve: Curves.easeOut);
                      },
                      child: Badge(
                        backgroundColor: Color(0XFFFEFEFE),
                        textColor: Color(0XFF222222),
                        label: Row(
                          children: const [
                            Icon(Icons.chevron_right_sharp),
                          ],
                        ),
                        largeSize: 28.0,
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
          Positioned(
              bottom: 5.0,
              right: 0.0,

              // 커지는 애니메이션
              // 갤러리모달 따로 관리 - component
              child: GalleryModal(
                  modalWidth: _modalWidth,
                  modalHeight: _modalHeight,
                  closeModal: closeModal)),
        ],
      ),
    );
  }
}

class Location {
  final String id;
  final String name;
  final String imageUrl;
  final double latitude;
  final double longitude;

  Location({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.latitude,
    required this.longitude,
  });
}
