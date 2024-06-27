import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:travelers_companion/global/constants/colors.dart';
import 'package:travelers_companion/global/constants/texts.dart';

import 'package:travelers_companion/features/auth/providers/user.dart';

import 'model/bottom_item.dart';
import '../buttons/icon_button.dart';

class BottomNavComp extends StatefulWidget {
  final int selected; // 현재 선택된 인덱스
  final Function(int) onSelect; // 선택 변경 시 호출할 함수

  const BottomNavComp({
    super.key,
    required this.selected,
    required this.onSelect,
  });

  @override
  _BottomNavState createState() => _BottomNavState();
}

// datas
final List<BottomItem> _bottomItems = [
  BottomItem(name: guides.bottomNavText.home, icon: Icons.home_rounded),
  BottomItem(name: guides.bottomNavText.planner, icon: Icons.map_outlined),
  BottomItem(name: guides.bottomNavText.login, icon: Icons.person),
];

class _BottomNavState extends State<BottomNavComp> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
        height: 60.0,
        color: gray3Color,
        elevation: 0.0,
        padding: EdgeInsets.all(0.0),
        child: Row(
          children: [
            Spacer(), // 좌측 공간
            ...List.generate(_bottomItems.length, (index) {
              return IconButtonComp(
                label: index == 2 && context.watch<UserProvider>().isLogined
                    ? guides.bottomNavText.mypage
                    : _bottomItems[index].name,
                icon: _bottomItems[index].icon,
                iconColor: widget.selected == index
                    ? Color(0xFFF14567)
                    : Color(0xFF222222),
                onSelect: () {
                  widget.onSelect(index);
                },
              );
            }),
            Spacer(), // 우측 공간
          ],
        ));
  }
}
