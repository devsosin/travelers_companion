import 'package:flutter/material.dart';

class SearchComp extends StatefulWidget {
  const SearchComp({super.key});

  @override
  _SearchState createState() => _SearchState();
}

class _SearchState extends State<SearchComp> {
  FocusNode _focusNode = FocusNode();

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
      duration: const Duration(seconds: 1),
      curve: Curves.fastOutSlowIn,
      child: Column(children: [
        Row(children: [
          Visibility(
              child: IconButton(
            icon: Icon(Icons.keyboard_arrow_left),
            onPressed: () => expandSearch(false),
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
              onChanged: (txt) {
                _searchText = txt;
              },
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
          child: SearchExpand(),
        )
      ]),
    );
  }
}

class SearchExpand extends StatefulWidget {
  const SearchExpand({super.key});

  @override
  _SearchExpandState createState() => _SearchExpandState();
}

class _SearchExpandState extends State<SearchExpand> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(5.0),
        // 기본 - 최근 여행 뱃지
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: List.generate(10, ((index) {
              return Icon(
                Icons.search,
                size: 96.0,
              );
            }))),
      ),
    );
  }
}
