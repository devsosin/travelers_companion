import 'package:custom_info_window/custom_info_window.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../utils/manage_pref.dart';

class GalleryGoogleMap extends StatefulWidget {
  final Function(GoogleMapController?) onMapCreated;
  final Set<Marker> markers;
  final CustomInfoWindowController customInfoWindowController;
  final Function(LatLng) onAddMarkerButtonPressed;

  const GalleryGoogleMap({
    super.key,
    required this.onMapCreated,
    required this.markers,
    required this.customInfoWindowController,
    required this.onAddMarkerButtonPressed,
  });

  @override
  _GalleryGoogleMapState createState() => _GalleryGoogleMapState();
}

class _GalleryGoogleMapState extends State<GalleryGoogleMap>
    with WidgetsBindingObserver {
  GoogleMapController? _mapController;
  CameraPosition? _lastCameraPosition;
  bool _includeMap = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    getLastLocation().then((savedLocation) {
      if (savedLocation != null) {
        final _latlng =
            LatLng(savedLocation['latitude']!, savedLocation['longitude']!);

        setState(() {
          _lastCameraPosition =
              CameraPosition(target: _latlng, zoom: savedLocation['zoom']!);
          changePosition(_lastCameraPosition!);
        });
      }
    });
  }

  void changePosition(CameraPosition c) {
    _mapController?.animateCamera(CameraUpdate.newLatLngZoom(c.target, c.zoom));
  }

  @override
  void dispose() {
    _mapController?.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && !isAppInForeground) {
      setState(() {
        isAppInForeground = true;
        _includeMap = true;
      });
    }

    // paused -> 앱이 내려갔을 때 (30초 이내로 다시 올리면 괜찮지않나? 체크)
    if (state == AppLifecycleState.paused && isAppInForeground) {
      setState(() {
        isAppInForeground = false;
        _includeMap = false;
      });
    }
  }

  final double _zoomLevel = 8.0;
  bool isAppInForeground = true;

  @override
  Widget build(BuildContext context) {
    return _includeMap
        ? GoogleMap(
            key: Key('google-map'),
            onMapCreated: (GoogleMapController? controller) {
              widget.onMapCreated(controller);
              _mapController = controller;

              if (_lastCameraPosition != null) {
                _mapController?.animateCamera(
                  CameraUpdate.newCameraPosition(
                    CameraPosition(
                        target: _lastCameraPosition!.target,
                        zoom: _lastCameraPosition!.zoom),
                  ),
                );
              }
              ;
            },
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
              _lastCameraPosition = position;
              widget.customInfoWindowController.onCameraMove!();
            },
            onCameraIdle: () {
              if (_lastCameraPosition != null) {
                saveLastLocation(
                    _lastCameraPosition!.target.latitude,
                    _lastCameraPosition!.target.longitude,
                    _lastCameraPosition!.zoom);
              }
            },
            markers: widget.markers, // 사진첩에 올라온 것 포함 -> 갤러리 상세로 이동
            zoomControlsEnabled: false,
          )
        : const SizedBox.shrink();
  }
}
