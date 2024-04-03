import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:travelers_companion/features/map/components/search_bar.dart';
import 'package:travelers_companion/global/components/buttons/badge_button.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  _MapState createState() => _MapState();
}

class _MapState extends State<MapScreen> {
  late GoogleMapController mapController;

  final LatLng _center = const LatLng(45.521563, -122.677433);

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  bool _showGallery = false;

  @override
  void initState() {
    super.initState();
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
              zoom: 11.0,
            ),
            zoomControlsEnabled: false,
          ),
          Padding(
            padding: EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SearchComp(),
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
              child: AnimatedContainer(
                width: _modalWidth,
                height: _modalHeight,
                duration: const Duration(milliseconds: 600),
                curve: Curves.fastOutSlowIn,
                padding: EdgeInsets.all(5.0),
                // modal
                child: Container(
                  decoration: ShapeDecoration(
                    color: Color(0xFFFEFEFE),
                    shape: RoundedRectangleBorder(
                      side: BorderSide(width: 1, color: Color(0xFFDADADA)),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    shadows: const [
                      BoxShadow(
                        color: Color(0x3F000000),
                        blurRadius: 2,
                        offset: Offset(0, 4),
                        spreadRadius: 0,
                      )
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      // 메뉴바
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                      builder: (context) => NewScreen()),
                                );
                              },
                              icon: Icon(Icons.filter_alt)),
                          Text('Trip Memory'),
                          IconButton(
                              onPressed: closeModal, icon: Icon(Icons.close)),
                        ],
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(5.0),
                          child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                  // 앞쪽 정렬
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    Container(
                                      width: 64,
                                      color: Colors.red,
                                      child: Text('hello'),
                                    ),
                                    Container(
                                      width: 64,
                                      color: Colors.red,
                                      child: Text('hello'),
                                    ),
                                  ])),
                        ),
                      )
                    ],
                  ),
                ),
              )),
        ],
      ),
    );
  }
}

class NewScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('New Screen'),
      ),
      body: Center(
        child: Text('This is a new screen'),
      ),
    );
  }
}
