import 'dart:math';

import 'package:flutter/material.dart';
import 'package:travelers_companion/global/components/buttons/base_button.dart';
import 'package:travelers_companion/global/constants/colors.dart';
import 'package:travelers_companion/global/constants/cities.dart';
import 'package:travelers_companion/global/constants/styles.dart';

import '../../map/model/location.dart';
import '../model/gallery.dart';

class BoardingPass extends StatelessWidget {
  bool isForm;
  void Function()? openModal;
  String? date;
  Gallery? gallery;
  Location? location;
  bool isSelected;
  BoardingPass(
      {super.key,
      this.isForm = false,
      this.openModal,
      this.date,
      this.gallery,
      this.location,
      this.isSelected = false});

  String _getCountryCode(String? name) {
    if (name == null) return '';
    return countryCodes[name] ?? name.substring(0, min(name.length, 3));
  }

  String _choiceName(String? name1, String? name2) {
    if (name1 == null && name2 == null) return '';

    final nameKorean1 = checkCityExist(name1);
    final nameKorean2 = checkCityExist(name2);

    if (nameKorean1 != null) {
      return name1!;
    }
    if (nameKorean2 != null) {
      return name2!;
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
      width: MediaQuery.of(context).size.width,
      decoration: ShapeDecoration(
        color: gray3Color,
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Memory Pass',
                  style: TextStyle(
                      color: gray0Color,
                      fontWeight: FontWeight.bold,
                      fontSize: 20.0),
                ),
                Image.asset(
                  'assets/samples/barcode.png',
                  // height: 36.0,
                  fit: BoxFit.cover,
                )
              ],
            ),
          ),
          Container(
              padding: EdgeInsets.all(16.0),
              color: subColor,
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 24.0, vertical: 12.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    'TO',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: gray0Color),
                                  ),
                                  Spacer()
                                ],
                              ),
                              Text(
                                // 나라
                                gallery != null
                                    ? _getCountryCode(
                                        gallery!.location.country.trim())
                                    : location != null
                                        ? _getCountryCode(location!.country)
                                        : '',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 36.0),
                              ),
                              Text(
                                gallery != null
                                    ? _choiceName(gallery!.location.city,
                                            gallery!.location.state)
                                        .toUpperCase()
                                    : location != null
                                        ? _choiceName(
                                                location!.city, location!.state)
                                            .toUpperCase()
                                        : '',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18.0),
                              )
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: Icon(
                          Icons.flight_takeoff,
                          size: 72.0,
                          color: gray1Color,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            Text('Departure Time',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: gray1Color))
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            // _date
                            isForm
                                ? SizedBox(
                                    // height: 24.0,
                                    child: Center(
                                      //글자 크기나 이런거 어떻게 해야될지..
                                      child: BaseButtonComp(
                                        onClicked: () {
                                          if (openModal != null) openModal!();
                                        },
                                        label: date!,
                                        iconColor: isSelected
                                            ? gray0Color
                                            : gray2Color,
                                        bgColor: gray3Color,
                                        hasborder: true,
                                        imagePath:
                                            Icons.calendar_today_outlined,
                                      ),
                                    ),
                                  )
                                : Text(
                                    gallery != null
                                        ? gallery!.traveledAt != null
                                            ? gallery!.traveledAt!
                                                .toIso8601String()
                                                .split('T')[0]
                                            : ''
                                        : '', // '12:40 SEP. 10 2018',
                                    style: TextStyle(color: gray1Color))
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              )),
          Padding(
            padding: EdgeInsets.all(12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Flexible(
                    child: Column(
                  children: [
                    Text('FLIGHT',
                        style: TextStyle(color: gray1Color, fontSize: 12.0),
                        textAlign: TextAlign.center),
                    Text(
                        isForm
                            ? 'O O O O O'
                            : gallery != null
                                ? gallery!.flight
                                : '',
                        style: TextStyle(color: gray1Color),
                        textAlign: TextAlign.center)
                  ],
                )),
                Container(width: 1, height: 24.0, color: gray1Color),
                Flexible(
                    child: Column(
                  children: [
                    Text('GATE',
                        style: TextStyle(color: gray1Color, fontSize: 12.0),
                        textAlign: TextAlign.center),
                    Text(
                        isForm
                            ? 'OOO'
                            : gallery != null
                                ? gallery!.gate
                                : '',
                        style: TextStyle(color: gray1Color),
                        textAlign: TextAlign.center)
                  ],
                )),
                Container(width: 1, height: 24.0, color: gray1Color),
                Flexible(
                    child: Column(
                  children: [
                    Text('SEAT NO.',
                        style: TextStyle(color: gray1Color, fontSize: 12.0),
                        textAlign: TextAlign.center),
                    Text(
                        isForm
                            ? 'OOO'
                            : gallery != null
                                ? gallery!.seatNo
                                : '',
                        style: TextStyle(color: gray1Color),
                        textAlign: TextAlign.center)
                  ],
                )),
              ],
            ),
          )
        ],
      ),
    );
  }
}
