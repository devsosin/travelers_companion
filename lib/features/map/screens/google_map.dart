import 'package:custom_info_window/custom_info_window.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../utils/manage_pref.dart';

class GalleryGoogleMap extends StatefulWidget {
  final Function(GoogleMapController?) onMapCreated;
  final Set<Marker> markers;
  final CustomInfoWindowController customInfoWindowController;
  final Function(LatLng) onAddMarkerButtonPressed;

  const GalleryGoogleMap(
      {super.key,
      required this.onMapCreated,
      required this.markers,
      required this.customInfoWindowController,
      required this.onAddMarkerButtonPressed});

  @override
  _GalleryGoogleMapState createState() => _GalleryGoogleMapState();
}

class _GalleryGoogleMapState extends State<GalleryGoogleMap>
    with WidgetsBindingObserver {
  GoogleMapController? mapController;
  bool _includeMap = true;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    mapController?.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    print('>>> state $state');
    if (state == AppLifecycleState.resumed) {
      _resetMap();
    }
  }

  void _resetMap() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          _includeMap = true;
        });
      }
    });

    if (mounted) {
      setState(() {
        _includeMap = false;
      });
    }
  }

  final double _zoomLevel = 8.0;

  @override
  Widget build(BuildContext context) {
    return _includeMap
        ? GoogleMap(
            key: Key('google-map'),
            onMapCreated: widget.onMapCreated,
            initialCameraPosition: CameraPosition(
              target: LatLng(37.77483, -122.41942), // 기본 위치는 San Francisco
              zoom: _zoomLevel,
            ),
            onTap: (latlang) {
              widget.customInfoWindowController.hideInfoWindow!();
              widget.markers.removeWhere((marker) =>
                  !marker.markerId.value.contains(RegExp("(trip|pin)")));
              // user login check
              widget.onAddMarkerButtonPressed(latlang);
            },
            onCameraMove: (position) {
              saveLastLocation(
                  position.target.latitude, position.target.longitude);
              widget.customInfoWindowController.onCameraMove!();
            },
            markers: widget.markers, // 사진첩에 올라온 것 포함 -> 갤러리 상세로 이동
            zoomControlsEnabled: false,
          )
        : const SizedBox.shrink();
  }
}
