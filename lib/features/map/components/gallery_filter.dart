import 'package:flutter/material.dart';
import 'package:calendar_date_picker2/calendar_date_picker2.dart';

import 'package:travelers_companion/global/components/buttons/base_button.dart';
import 'package:travelers_companion/global/components/modal/services/open_modal.dart';
import 'package:travelers_companion/global/constants/colors.dart';
import 'package:travelers_companion/global/constants/texts.dart';

class GalleryFilter extends StatefulWidget {
  void Function() onSetup;

  GalleryFilter({super.key, required this.onSetup});

  _FilterState createState() => _FilterState();
}

class _FilterState extends State<GalleryFilter> {
  List<DateTime?> _dates = [];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        BaseButtonComp(
            onClicked: () {
              openModal(
                context,
                guides.galleryPageText.formDatePicker,
                Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(children: [
                      CalendarDatePicker2(
                        config: CalendarDatePicker2Config(
                          calendarType: CalendarDatePicker2Type.range,
                        ),
                        value: _dates,
                        onValueChanged: (dates) {
                          setState(() {
                            _dates = dates;
                          });
                        },
                      ),
                      BaseButtonComp(
                          onClicked: () => Navigator.of(context).pop(),
                          label: guides.okBtnText,
                          iconColor: gray3Color,
                          bgColor: mainColor)
                    ])),
              );
            },
            label: _dates.length == 2
                ? '${_dates[0].toString().split(' ')[0]} - ${_dates[1].toString().split(' ')[0]}'
                : '${DateTime.now().subtract(Duration(days: 365)).toString().split(' ')[0]} - ${DateTime.now().toString().split(' ')[0]}',
            iconColor: gray1Color,
            imagePath: Icons.calendar_today_outlined,
            hasborder: true,
            bgColor: gray3Color),
        BaseButtonComp(
            onClicked: widget.onSetup,
            label: guides.galleryPageText.formAcceptButton,
            iconColor: gray3Color,
            bgColor: mainColor)
      ],
    );
  }
}
