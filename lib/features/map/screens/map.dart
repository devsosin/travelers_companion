import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui';

import 'package:flutter_cache_manager/file.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:http/http.dart' as http;

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:custom_info_window/custom_info_window.dart';

import 'package:travelers_companion/main.dart';
import 'package:travelers_companion/global/components/buttons/badge_button.dart';
import 'package:travelers_companion/global/constants/countries.dart';

import '../controllers/pin.dart';
import '../../auth/providers/user.dart';
import '../../gallery/controllers/gallery.dart';
import '../../gallery/model/gallery.dart';
import '../../gallery/screens/gallery_detail.dart';
import '../../gallery/services/gallery.dart';
import '../components/gallery_modal.dart';
import '../components/search_bar.dart';
import '../components/info_window.dart';
import '../controllers/location.dart';
import '../model/location_req.dart';
import '../model/location_res.dart';
import '../model/location.dart' as model;
import '../model/pin.dart';
import '../model/pin_res.dart';
import '../services/location.dart';
import '../services/pin.dart';

Future<void> saveLastLocation(double latitude, double longitude) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setDouble('lastLatitude', latitude);
  await prefs.setDouble('lastLongitude', longitude);
}

Future<Map<String, double>?> getLastLocation() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  double? latitude = prefs.getDouble('lastLatitude');
  double? longitude = prefs.getDouble('lastLongitude');
  if (latitude != null && longitude != null) {
    return {'latitude': latitude, 'longitude': longitude};
  }
  return null;
}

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

class _MapState extends State<MapScreen> with RouteAware {
  late GoogleMapController mapController;
  final CustomInfoWindowController _customInfoWindowController =
      CustomInfoWindowController();

  final locationController = LocationController(LocationService());

  double _zoomLevel = 8.0;

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
    _customInfoWindowController.googleMapController = controller;

    if (lastPosition != null) {
      mapController.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(target: lastPosition!, zoom: _zoomLevel),
        ),
      );
    }
  }

  final Set<Marker> _markers = {};

  bool _showGallery = false;

  final galleryController = GalleryController(GalleryService());
  List<Gallery> galleries = [];

  Future<void> getGalleries() async {
    try {
      final galleryList = (await galleryController.getGalleries()).galleries;
      setState(() {
        galleries = galleryList;
      });
    } catch (e) {
      setState(() {
        galleries = [];
      });
    }
  }

  List<Pin> pins = [];

  final pinController = PinController(PinService());

  Future<void> getPins() async {
    try {
      final pinList = (await pinController.getPins()).pins;
      setState(() {
        pins = pinList;
      });
    } catch (e) {
      setState(() {
        pins = [];
      });
    }
  }

  LatLng? lastPosition;

  @override
  void initState() {
    super.initState();

    final userProvider = Provider.of<UserProvider>(context, listen: false);

    // userProvider.addListener(() {
    //   setState(() {
    //     _markers.clear();
    //   });
    //   if (userProvider.isLogined) {
    //     print('>>> userProvider isLogined 호출');
    //     getGalleries().then((v) => _loadGalleryMarkers());
    //     getPins().then((v) => _loadPinMarkers());
    //   }
    // });
    setState(() {
      _markers.clear();
    });
    // 두번 호출됨
    if (userProvider.isLogined) {
      getGalleries().then((v) => _loadGalleryMarkers());
      getPins().then((v) => _loadPinMarkers());
    }
    getLastLocation().then((savedLocation) {
      if (savedLocation != null) {
        setState(() {
          lastPosition =
              LatLng(savedLocation['latitude']!, savedLocation['longitude']!);
        });
      }
    });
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
    mapController.animateCamera(CameraUpdate.newLatLngZoom(LatLng(x, y), 5));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context) as PageRoute);
  }

  // @override
  // void didPush() {
  //   // Called when this page has been pushed.
  // }

  @override
  void didPopNext() {
    print('>>> pop next 호출');
    setState(() {
      _markers.clear();
    });
    getGalleries().then((v) => _loadGalleryMarkers());
    getPins().then((v) => _loadPinMarkers());
  }

  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _customInfoWindowController.dispose();
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  final Map<String, int> locationIdx = {
    'route': 0,
    'neighborhood': 1,
    'locality': 2,
    'administrative_area_level_2': 3,
    'administrative_area_level_1': 4,
    'country': 5,
  };

  Future<LocationResponse?> getAddressFromLatLng(
      context, double lat, double lng) async {
    String mapApiKey = '';
    String _host = 'https://maps.google.com/maps/api/geocode/json';
    final url = '$_host?key=$mapApiKey&language=ko&latlng=$lat,$lng'; // ko
    var response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      Map<String, dynamic> data = jsonDecode(response.body);
      List _addressComponents = data["results"]![0]["address_components"];

      final List<String> locationInfo = List.generate(6, (_) => '').toList();

      // country / village -> city -> state

      print(_addressComponents.toString());
      _addressComponents.forEach((item) {
        locationIdx.containsKey(item['types'][0])
            ? locationInfo[locationIdx[item['types'][0]]!] =
                item['long_name'].trim()
            : null;
      });
      // this.route, this.neighborhood, this.village, this.city,
      // this.state, this.country

      // 필요한 것만 체크하여 가져오기
      // types: list
      // country 포함 - 국가
      // administrative_area_level_1 포함 - Oregon 오레곤 주 (state)
      // administrative_area_level_2 포함 - Multnomah County (County)
      // locality 포함 - 시 (City) Portland
      // neighborhood 포함 - Southwest Portland
      // route 포함 - street (큰 플랜에 이거까진 좀..) - 큰 계획용, 세부 계획용
      // 핀 등록 -> 저장, 핀 등록 안하고 체크만 -> 삭제
      // 개인별 핀 등록
      // political 뒤에서부터 저장? (5단계까지만 - 이름 설정 할 수 있게 하면되지 뭐)

      // 1 - city, 2 - 행정동, 3 - 도시(행정구), 4 - 국가
      // data["results"][0][0] - plus_code
      // data["results"][0][1]["long_name"] - locality, political (Corona)
      // data["results"][0][2]["long_name"] - 행정구역 2레벨 (Riverside Country)
      // data["results"][0][3]["long_name"] - 행정구역 1레벨 (Califonia)
      // data["results"][0][4]["long_name"] - 국가
      // if (_zoomLevel >= 9.0) {
      //   print("data ==== ${_addressComponents[1]['long_name']}");
      // } else if (_zoomLevel >= 5.0) {
      //   print("data ==== ${_addressComponents[2]['long_name']}");
      // } else if (_zoomLevel >= 3.5) {
      //   print("data ==== ${_addressComponents[3]['long_name']}");
      // } else {
      //   // 나라는 없을때도 있는듯?
      //   try {
      //     print("data ==== ${_addressComponents[4]['long_name']}");
      //   } catch (e) {
      //     print("data ==== ${_addressComponents[0]['long_name']}");
      //   }
      // }

      LocationCreateReq locationReq = LocationCreateReq(
        lat,
        lng,
        locationInfo[0],
        locationInfo[1],
        locationInfo[2],
        locationInfo[3],
        locationInfo[4],
        locationInfo[5],
      );

      LocationResponse location =
          await locationController.createLocation(locationReq);
      return location;
      // return location.toEntity();
    }
  }

  void _onAddMarkerButtonPressed(LatLng latlang) async {
    // 뭔가 정리해야될듯?

    LocationResponse? res = await getAddressFromLatLng(
        context, latlang.latitude, latlang.longitude);
    LatLng _latLng = latlang;
    model.Location location = res!.toEntity();

    Future<void> _createPin() async {
      try {
        PinResponse pin = await pinController.createPin(location, "");
        setState(() {
          pins.add(pin.toEntity());
          _markers.removeWhere(
              (e) => !e.markerId.value.contains(RegExp("(pin|trip)")));
        });
        _customInfoWindowController.hideInfoWindow!();

        Future<void> _removePin() async {
          await pinController.removePin(pin.id);
          setState(() {
            pins.removeWhere((e) => e.id == pin.id);
            _markers.removeWhere(
                (e) => e.markerId.value.contains('pin-${pin.id.toString()}'));
          });
          _customInfoWindowController.hideInfoWindow!();
        }

        _customInfoWindowController.addInfoWindow!(
          InfoWindowComp(
            controller: _customInfoWindowController,
            location: location,
            removePin: _removePin,
          ),
          _latLng,
        );
        _markers
            .add(await getPinMarker(pin.toEntity()).then((value) => value!));
      } catch (e) {
        print(e);
      }
    }

    _customInfoWindowController.addInfoWindow!(
      InfoWindowComp(
        controller: _customInfoWindowController,
        location: location,
        createPin: _createPin,
      ),
      _latLng,
    );
    setState(() {
      _markers.add(
        Marker(
          markerId: MarkerId(_latLng.toString()),
          position: _latLng,
          onTap: () {
            _customInfoWindowController.addInfoWindow!(
              InfoWindowComp(
                controller: _customInfoWindowController,
                location: location,
                createPin: _createPin,
              ),
              _latLng,
            );
          },
          consumeTapEvents: true,
        ),
      );
    });
  }

  // 갤러리 상세 화면으로 이동하는 함수
  void _openGalleryDetailScreen(BuildContext context, String galleryId) {
    Navigator.of(context).push(
      MaterialPageRoute(
          builder: (context) => GalleryDetailScreen(galleryId: galleryId)),
    );
  }

  final String _imageHost = dotenv.env['IMAGE_HOST']!;
  Future<void> _loadGalleryMarkers() async {
    List<Location> locations = galleries
        .map((gallery) => Location(
            id: gallery.id,
            name: 'trip-${gallery.id}',
            imageUrl: '$_imageHost/w140/${gallery.photos[0]}',
            latitude: gallery.location.lat,
            longitude: gallery.location.lng))
        .toList();

    List<Marker> customMarkers = await Future.wait(
      locations.map((location) async {
        try {
          return await CustomMarker.buildMarkerFromUrl(
            id: location.name,
            // 생성후에 바로 호출하면 에러
            url: location.imageUrl,
            position: LatLng(location.latitude, location.longitude),
            width: 100,
            onTap: () {
              _openGalleryDetailScreen(context, location.id);
            },
          ).then((value) => value!);
        } catch (e) {
          print('이미지 아직 업로드되지 않음');
          return await CustomMarker.buildMarkerFromUrl(
            id: location.name,
            // 기본 이미지 보여주기
            url: '$_imageHost/w140/00edcd2d-0724-4171-bbdd-7eae5139a8c5.jpg',
            position: LatLng(location.latitude, location.longitude),
            width: 100,
            onTap: () {
              _openGalleryDetailScreen(context, location.id);
            },
          ).then((value) => value!);
        }
      }),
    );

    setState(() {
      _markers.addAll(customMarkers);
    });
  }

  Future<Marker?> getPinMarker(Pin pin) async {
    LatLng _latLng = LatLng(pin.location.lat, pin.location.lng);
    Future<void> _removePin() async {
      await pinController.removePin(pin.id);
      setState(() {
        pins.removeWhere((e) => e.id == pin.id);
        _markers.removeWhere(
            (e) => (e.markerId.value == 'pin-${pin.id.toString()}'));
      });

      _customInfoWindowController.hideInfoWindow!();
    }

    return Marker(
      markerId: MarkerId("pin-${pin.id.toString()}"),
      position: _latLng,
      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
      onTap: () {
        _customInfoWindowController.addInfoWindow!(
          InfoWindowComp(
            controller: _customInfoWindowController,
            location: pin.location,
            removePin: _removePin,
          ),
          _latLng,
        );
      },
      consumeTapEvents: true,
    );
  }

  Future<void> _loadPinMarkers() async {
    List<Marker> customMarkers = await Future.wait(
        pins.map((pin) => getPinMarker(pin).then((value) => value!)));

    setState(() {
      _markers.addAll(customMarkers);
    });
  }
  // _loadPins()

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          GoogleMap(
            onMapCreated: _onMapCreated,
            initialCameraPosition: CameraPosition(
              target: lastPosition ??
                  LatLng(37.77483, -122.41942), // 기본 위치는 San Francisco
              zoom: _zoomLevel,
            ),
            onTap: (latlang) {
              _customInfoWindowController.hideInfoWindow!();
              _markers.removeWhere((marker) =>
                  !marker.markerId.value.contains(RegExp("(trip|pin)")));
              // user login check
              _onAddMarkerButtonPressed(latlang);
            },
            onCameraMove: (position) {
              setState(() {
                _zoomLevel = position.zoom;
              });

              saveLastLocation(
                  position.target.latitude, position.target.longitude);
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
                SearchComp(changeLocation: (x, y) {
                  _onAddMarkerButtonPressed(LatLng(x, y));

                  changePosition(x, y);
                }),
                Row(
                  children: [
                    Flexible(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.all(1.0),
                        controller: _scrollController,
                        child: Row(
                          children: pins.reversed
                              .map(
                                // 간격이 너무 넓은디?
                                // 아이콘 이미지 -> 국가 아이콘으로 변경
                                (pin) => BadgeButtonComp(
                                  icon: countryIcons[pin.location
                                      .country], // Icons.holiday_village,
                                  label: pin.location.village != ''
                                      ? pin.location.village
                                      : pin.location.state != ''
                                          ? pin.location.state
                                          : '나의 핀',
                                  iconColor: Color(0xFF222222),
                                  onPressed: () {
                                    changePosition(
                                        pin.location.lat, pin.location.lng);
                                  },
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    ),

                    SizedBox(width: 10.0),
                    // 길이가 짧으면 사라지게? 굳이..?
                    pins.isEmpty
                        ? SizedBox(
                            width: 0.0,
                          )
                        : TextButton(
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
          Visibility(
              visible: !_showGallery,
              child: Positioned(
                right: 16,
                bottom: 72,
                child: FloatingActionButton(
                  onPressed: showModal,
                  backgroundColor: Color(0xFFFEFEFE),
                  foregroundColor: Color(0xFFF14567),
                  child: Icon(
                    Icons.photo_camera_back_rounded,
                    size: 36.0,
                  ),
                ),
              )),
          Positioned(
              bottom: 66.0,
              right: 0.0,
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
