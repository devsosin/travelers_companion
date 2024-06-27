import 'dart:io';
import 'package:flutter/material.dart';
import 'package:custom_info_window/custom_info_window.dart';

import 'package:travelers_companion/global/components/buttons/base_button.dart';
import 'package:travelers_companion/global/constants/colors.dart';
import 'package:travelers_companion/global/constants/cities.dart';
import 'package:travelers_companion/global/constants/texts.dart';

import 'package:travelers_companion/features/gallery/screens/gallery_form.dart';

import '../model/location.dart';

class InfoWindowComp extends StatelessWidget {
  final CustomInfoWindowController controller;
  final Location location;
  Function? removePin;
  Function? createPin;

  InfoWindowComp(
      {super.key,
      required this.controller,
      required this.location,
      this.removePin,
      this.createPin});

  // 갤러리 생성 화면으로 이동하는 함수
  void _openGalleryFormScreen(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
          builder: (context) => GalleryFormScreen(location: location)),
    );
  }

  String _getCountryName(String? name) {
    if (name == null) return '';

    final lang = Platform.localeName.split('_')[0];
    if (lang == 'ko') {
      return countryKoreans[name] ?? name;
    }

    return name;
  }

  String _getCityName(String? name1, String? name2) {
    if (name1 == null && name2 == null) return '';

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

    return targetName;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: ShapeDecoration(
        color: gray3Color,
        shape: RoundedRectangleBorder(
          side: BorderSide(width: 1, color: gray2Color),
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(5),
          ),
        ),
        shadows: const [
          BoxShadow(
            color: Colors.black,
            blurRadius: 4,
            offset: Offset(0, 4),
            spreadRadius: 0,
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // header
          Container(
            decoration: ShapeDecoration(
              color: mainColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(5)),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Flexible(
                    child: Row(children: [
                      // 국가별 이미지 가져오기
                      Image.network(
                        countryIcons[location.country] ??
                            'https://cdn-icons-png.flaticon.com/32/39/39897.png',
                        width: 14.0,
                      ),
                      SizedBox(width: 12.0),
                      Text(
                        _getCountryName(location.country),
                        style: TextStyle(color: gray3Color),
                      ),
                    ]),
                  ),
                  Flexible(
                      child: GestureDetector(
                          onTap: () => controller.hideInfoWindow!(),
                          child: Icon(Icons.close, color: gray3Color))),
                ],
              ),
            ),
          ),
          SizedBox(height: 12.0),
          // body
          Expanded(
            child: Center(
                child: Text(
              _getCityName(location.city, location.state),
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold),
            )),
          ),
          // 버튼
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Row(
              children: [
                Flexible(
                    child: BaseButtonComp(
                        onClicked: () {
                          // 핀으로 갤러리 생성하면 기본적으로 삭제
                          if (removePin != null) {
                            removePin!();
                          }
                          controller.hideInfoWindow!();
                          _openGalleryFormScreen(context);
                        },
                        label: guides.infoWindowText.addGallery,
                        iconColor: mainColor,
                        bgColor: subColor)),
                SizedBox(width: 8.0),
                Flexible(
                    child: BaseButtonComp(
                        onClicked: () {
                          if (removePin != null) {
                            removePin!();
                          }
                          if (createPin != null) {
                            createPin!();
                          }
                        },
                        label: removePin != null
                            ? guides.infoWindowText.deletePin
                            : guides.infoWindowText.addPin,
                        iconColor: mainColor,
                        bgColor: subColor)),
              ],
            ),
          )
        ],
      ),
    );
  }
}
