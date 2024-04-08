import 'package:flutter/material.dart';
import 'package:travelers_companion/features/map/model/search.dart';
import 'package:travelers_companion/global/components/buttons/badge_text_button.dart';
import 'package:travelers_companion/global/constants/colors.dart';
import 'package:travelers_companion/global/constants/styles.dart';

import 'search_item.dart';

class SearchComp extends StatefulWidget {
  final void Function(double, double) changeLocation;

  SearchComp({super.key, required this.changeLocation});

  @override
  _SearchState createState() => _SearchState();
}

class _SearchState extends State<SearchComp> {
  final FocusNode _focusNode = FocusNode();

  bool _expand = false;
  String _searchText = '';
  double _height = 52.0;

  @override
  void initState() {
    super.initState();
  }

  void expandSearch(bool x) {
    // 포커스 진입하면 열고, 화면 누르면 닫히게?
    setState(() {
      if (!x) _focusNode.unfocus();
      _expand = x;
      _height = x ? 480.0 : 52.0;
    });
  }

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
            changeLocation: widget.changeLocation,
          ),
        )
      ]),
    );
  }
}

class SearchExpand extends StatefulWidget {
  final void Function(double x, double y) changeLocation;

  String searchText;

  SearchExpand(
      {super.key, required this.searchText, required this.changeLocation});

  @override
  _SearchExpandState createState() => _SearchExpandState();
}

class _SearchExpandState extends State<SearchExpand> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void didUpdateWidget(covariant SearchExpand oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.searchText != widget.searchText) {
      setState(() {});
    }
  }

  List<SearchItem> countries = [
    SearchItem(text: '오사카', x: 37.715133, y: 126.734086),
    SearchItem(text: '오사카', x: 37.715133, y: 126.734086),
    SearchItem(text: '오사카', x: 37.715133, y: 126.734086),
    SearchItem(text: '오사카', x: 37.715133, y: 126.734086),
    SearchItem(text: '오사카', x: 37.715133, y: 126.734086),
    SearchItem(text: '오사카', x: 37.715133, y: 126.734086),
  ];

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
                ? countries
                    .where((SearchItem country) =>
                        country.text.startsWith(widget.searchText))
                    .map((SearchItem item) => SearchItemComp(
                        text: item.text,
                        onClick: () => widget.changeLocation(item.x, item.y)))
                    .toList()
                : [
                    // 테마들
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('최근 같이 여행가기 좋은 도시',
                            style: TextStyle(color: gray1Color)),
                        SizedBox(
                          height: 16.0,
                        ),
                        Wrap(
                          children: [
                            TextBadgeButtonComp(
                                onPressed: () {},
                                label: '오사카',
                                textColor: gray1Color)
                          ],
                        )
                      ],
                    ),
                  ]),
      ),
    ));
  }
}
