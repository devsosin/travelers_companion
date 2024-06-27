import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:custom_info_window/custom_info_window.dart';
import 'package:travelers_companion/global/constants/texts.dart';

import 'package:travelers_companion/main.dart';
import 'package:travelers_companion/global/constants/cities.dart';
import 'package:travelers_companion/global/components/buttons/badge_button.dart';

import 'google_map.dart';
import '../utils/custom_marker.dart';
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
import '../model/location.dart';
import '../model/location_res.dart';
import '../model/pin.dart';
import '../model/pin_res.dart';
import '../services/location.dart';
import '../services/pin.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  _MapState createState() => _MapState();
}

class _MapState extends State<MapScreen> with RouteAware {
  // 지도 관련
  GoogleMapController? _mapController;
  final CustomInfoWindowController _customInfoWindowController =
      CustomInfoWindowController();
  final Set<Marker> _markers = {};

  final locationController = LocationController(LocationService());

  // 마커 관련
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

  @override
  void initState() {
    super.initState();

    final userProvider = Provider.of<UserProvider>(context, listen: false);

    userProvider.addListener(() {
      setState(() {
        _markers.clear();
      });
      if (mounted && userProvider.isLogined) {
        getGalleries().then((v) => _loadGalleryMarkers());
        getPins().then((v) => _loadPinMarkers());
      }
    });
  }

  @override
  void dispose() {
    _mapController?.dispose();
    _customInfoWindowController.dispose();
    routeObserver.unsubscribe(this);
    super.dispose();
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

  void _onMapCreated(GoogleMapController? controller) {
    _mapController = controller;
    _customInfoWindowController.googleMapController = controller;
  }

  void changePosition(double x, double y) {
    _mapController?.animateCamera(CameraUpdate.newLatLngZoom(LatLng(x, y), 5));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context) as PageRoute);
  }

  @override
  void didPopNext() {
    // print('>>> pop next 호출');
    setState(() {
      _markers.clear();
    });
    getGalleries().then((v) => _loadGalleryMarkers());
    getPins().then((v) => _loadPinMarkers());
  }

  final ScrollController _scrollController = ScrollController();

  // 갤러리 상세 화면으로 이동하는 함수
  void _openGalleryDetailScreen(BuildContext context, String galleryId) {
    Navigator.of(context).push(
      MaterialPageRoute(
          builder: (context) => GalleryDetailScreen(galleryId: galleryId)),
    );
  }

  final String _imageHost = dotenv.env['IMAGE_HOST']!;
  Future<void> _loadGalleryMarkers() async {
    List<LocationMarker> locations = galleries
        .map((gallery) => LocationMarker(
            id: gallery.id,
            name: 'trip-${gallery.id}',
            imageUrl: '$_imageHost/w140/${gallery.photos[0]}',
            latitude: gallery.location.lat,
            longitude: gallery.location.lng))
        .toList();

    List<Marker> customMarkers = await Future.wait(
      locations.map((location) async {
        // 왜 계속 멈추지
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
            url: '$_imageHost/w140/loading_img.png',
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

  Future<LocationResponse> locationCreate(double lat, double lng) async {
    List<String>? locationInfo =
        await locationController.getLocationFromLatLng(lat, lng);

    LocationResponse location =
        await locationController.createLocation(lat, lng, locationInfo!);

    return location;
  }

  void _onAddMarkerButtonPressed(LatLng latlang) async {
    LocationResponse? res;
    try {
      res = await locationCreate(latlang.latitude, latlang.longitude);
    } catch (e) {
      print(">>> user not logined, $e");
      return;
    }
    LatLng _latLng = latlang;
    Location location = res.toEntity();

    Future<void> _createPin() async {
      try {
        PinResponse pin = await pinController.createPin(location, "");
        setState(() {
          pins.add(pin.toEntity());
          _markers.removeWhere(
              (e) => !e.markerId.value.contains(RegExp("(pin|trip)")));
        });
        // info window에 있음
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

  String? _getCityName(String? name1, String? name2) {
    if (name1 == null && name2 == null) return null;

    final nameKorean1 = checkCityExist(name1);
    final nameKorean2 = checkCityExist(name2);

    if (nameKorean1 != null) {
      return nameKorean1;
    }
    if (nameKorean2 != null) {
      return nameKorean2;
    }

    String targetName = '';
    if (name1!.isEmpty) {
      targetName = name2!;
    }
    if (name2!.isEmpty) {
      targetName = name1;
    }

    if (targetName.isEmpty) {
      targetName = name1.length < name2.length ? name1 : name2;
    }

    return targetName.substring(0, min(targetName.length, 20));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          GalleryGoogleMap(
            onMapCreated: _onMapCreated,
            markers: _markers,
            customInfoWindowController: _customInfoWindowController,
            onAddMarkerButtonPressed: _onAddMarkerButtonPressed,
          ),
          CustomInfoWindow(
            controller: _customInfoWindowController,
            width: MediaQuery.of(context).size.width / 1.7,
            height: 172,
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
                                (pin) => BadgeButtonComp(
                                  icon: countryIcons[pin.location.country],
                                  label: _getCityName(pin.location.city,
                                          pin.location.state) ??
                                      guides.pinDefault, // # pin text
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
                  tooltip: 'open gallery list modal',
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
