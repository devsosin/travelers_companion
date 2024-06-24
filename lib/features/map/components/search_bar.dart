import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../auth/providers/user.dart';
import '../model/theme.dart';
import '../model/place.dart';
import '../services/theme.dart';
import '../services/place.dart';
import '../controllers/theme.dart';
import '../controllers/place.dart';
import 'search_item.dart';

import 'package:travelers_companion/global/components/buttons/badge_text_button.dart';
import 'package:travelers_companion/global/constants/colors.dart';
import 'package:travelers_companion/global/constants/styles.dart';

class SearchComp extends StatefulWidget {
  final void Function(double, double) changeLocation;

  SearchComp({super.key, required this.changeLocation});

  @override
  _SearchState createState() => _SearchState();
}

class _SearchState extends State<SearchComp> {
  final FocusNode _focusNode = FocusNode();
  final placeController = PlaceController(PlaceService());
  List<Place> places = [];
  List<Map<String, dynamic>> searchPlaces = [];

  bool _expand = false;
  String _searchText = '';
  double _height = 52.0;

  @override
  void initState() {
    super.initState();
    getPlaces();
    // 데이터 가져오기
    searchController.addListener(() {
      final text = searchController.text;
      if (text.isNotEmpty && text[0] == text[0].toUpperCase()) {
        searchController.value = searchController.value.copyWith(
          text: text[0].toLowerCase() + text.substring(1),
          selection: TextSelection.fromPosition(
            TextPosition(offset: searchController.selection.baseOffset),
          ),
        );
      }
    });

    final userProvider = Provider.of<UserProvider>(context, listen: false);

    userProvider.addListener(() {
      if (userProvider.isLogined) {
        getPlaces();
      }
    });
  }

  // 여기에 데이터들 쫙 가져오기
  Future<void> getPlaces() async {
    try {
      final placeList = (await placeController.getPlaces())?.places;
      // print('>>> themelist? $placeList');
      if (placeList == null) return;
      setState(() {
        places = placeList;
        searchPlaces = placeList
            .asMap()
            .entries
            .map((entry) => {
                  'id': entry.key,
                  'text': entry.value.city.replaceAll(" ", "").toLowerCase()
                })
            .toList();
      });
    } catch (e) {
      print('>>> error? $e');
      if (mounted) {
        setState(() {
          places = [];
        });
      }
    }
  }

  void expandSearch(bool x) {
    // 포커스 진입하면 열고, 화면 누르면 닫히게?
    setState(() {
      if (!x) _focusNode.unfocus();
      _expand = x;
      _height = x ? 480.0 : 52.0;
    });
  }

  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      width: MediaQuery.of(context).size.width,
      height: _height,
      decoration: ShapeDecoration(
        color: Color(0xFFFEFEFE),
        shape: roundedBorder,
        shadows: const [
          BoxShadow(
            color: Color(0x3F000000),
            blurRadius: 2,
            offset: Offset(0, 4),
            spreadRadius: 0,
          )
        ],
      ),
      duration: const Duration(milliseconds: 600),
      curve: Curves.fastOutSlowIn,
      child: Column(children: [
        Row(children: [
          Visibility(
              child: IconButton(
            icon: Icon(_expand ? Icons.keyboard_arrow_left : Icons.menu),
            onPressed: () => expandSearch(!_expand),
          )),
          SizedBox(
            width: 24,
          ),
          Expanded(
              child: Focus(
            onFocusChange: (v) {
              if (v) expandSearch(true);
            },
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                  hintText: '여행할 나라, 도시 검색',
                  border: InputBorder.none,
                  hintStyle: TextStyle(color: Color(0xFFDADADA))),
              focusNode: _focusNode,
              onChanged: (txt) => setState(() {
                _searchText = txt;
              }),
            ),
          )),
          Icon(Icons.search),
          SizedBox(
            width: 24,
          ),
        ]),
        // Search Expand Area

        Visibility(
          visible: _expand,
          child: SearchExpand(
            searchText: _searchText,
            changeLocation: (x, y) {
              expandSearch(false);
              searchController.clear();

              setState(() {
                _searchText = "";
              });
              return widget.changeLocation(x, y);
            },
            searchPlaces: searchPlaces,
            places: places,
            clickPlace: (id) => placeController.clickPlace(id),
          ),
        )
      ]),
    );
  }
}

class SearchExpand extends StatefulWidget {
  final void Function(double x, double y) changeLocation;
  final void Function(String id) clickPlace;

  String searchText;

  List<Place> places = [];
  List<Map<String, dynamic>> searchPlaces = [];

  SearchExpand(
      {super.key,
      required this.searchText,
      required this.changeLocation,
      required this.clickPlace,
      required this.places,
      required this.searchPlaces});

  @override
  _SearchExpandState createState() => _SearchExpandState();
}

class _SearchExpandState extends State<SearchExpand> {
  final themeController = ThemeController(ThemeService());
  List<ThemePlace> themes = [];
  @override
  void initState() {
    super.initState();
    getThemes();
    // 한번만 호출
  }

  @override
  void didUpdateWidget(covariant SearchExpand oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.searchText != widget.searchText) {}
  }

  Future<void> getThemes() async {
    try {
      final themeList = (await themeController.getThemes())?.themes;

      if (themeList == null) return;
      setState(() {
        themes = themeList;
      });
    } catch (e) {
      print('>>> error? $e');
      if (mounted) {
        setState(() {
          themes = [];
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: SingleChildScrollView(
      padding: EdgeInsets.all(5.0),
      // 기본 - 최근 여행 뱃지
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: widget.searchText.isNotEmpty
                // 한번에 처리하는건 무리가 있음
                ? widget.searchPlaces
                    .where((sp) => sp['text'].contains(widget.searchText))
                    .take(10)
                    .map((item) => SearchItemComp(
                        text: widget.places[item['id']].city,
                        onClick: () {
                          widget.clickPlace(widget.places[item['id']].id);
                          widget.changeLocation(widget.places[item['id']].lat,
                              widget.places[item['id']].lng);
                        }))
                    .toList()
                : [
                    // 테마들
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: themes
                          .map(
                            (theme) => Padding(
                              padding: EdgeInsets.only(bottom: 28.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(theme.title,
                                      style: TextStyle(color: gray1Color)),
                                  SizedBox(
                                    height: 16.0,
                                  ),
                                  Wrap(
                                    spacing: 12.0,
                                    children: theme.places
                                        .map((place) => TextBadgeButtonComp(
                                            onPressed: () {
                                              themeController.clickThemePlace(
                                                  theme.id, place.id);
                                              widget.changeLocation(
                                                  place.lat, place.lng);
                                            },
                                            label: place.city,
                                            textColor: gray1Color))
                                        .toList(),
                                  )
                                ],
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ]),
      ),
    ));
  }
}
