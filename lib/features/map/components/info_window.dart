import 'package:custom_info_window/custom_info_window.dart';
import 'package:flutter/material.dart';
import 'package:travelers_companion/features/gallery/screens/gallery_form.dart';
import 'package:travelers_companion/global/components/buttons/base_button.dart';
import 'package:travelers_companion/global/constants/colors.dart';
import 'package:travelers_companion/global/constants/countries.dart';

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
                        countryIcons[location.country] != null
                            ? countryIcons[location.country]!
                            : 'https://cdn-icons-png.flaticon.com/32/39/39897.png',
                        width: 14.0,
                      ),
                      SizedBox(width: 12.0),
                      Text(
                        location.country, // 한글로 변환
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
          Center(
              child: Text(
            location.state != '' ? location.state : location.village, // 줌 상태 체크
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold),
          )),
          SizedBox(height: 12.0),
          // 버튼
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.0),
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
                        label: '사진첩 추가',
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
                        label: removePin != null ? '핀 제거' : '핀 등록',
                        iconColor: mainColor,
                        bgColor: subColor)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
