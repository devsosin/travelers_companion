import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:travelers_companion/global/components/buttons/base_button.dart';
import 'package:travelers_companion/global/components/modal/services/open_modal.dart';
import 'package:travelers_companion/global/constants/colors.dart';

import '../components/boarding_pass.dart';
import 'gallery_base.dart';

typedef OnPickImageCallback = void Function(
    double? maxWidth, double? maxHeight, int? quality);

class GalleryFormScreen extends StatefulWidget {
  // 지역 정보 받아오기 (도시, 국가)
  const GalleryFormScreen({super.key});

  @override
  _GalleryState createState() => _GalleryState();
}

class _GalleryState extends State<GalleryFormScreen> {
  List<XFile>? _mediaFileList;
  DateTime _date = DateTime.now();
  bool _dateIsSelected = false;

  final TextEditingController maxWidthController = TextEditingController();
  final TextEditingController maxHeightController = TextEditingController();
  final TextEditingController qualityController = TextEditingController();

  List<bool> _uploadStatus = [];

  dynamic _pickImageError;
  bool isVideo = false;

  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    maxWidthController.dispose();
    maxHeightController.dispose();
    qualityController.dispose();
  }

  Future<void> _displayPickImageDialog(
      BuildContext context, OnPickImageCallback onPick) async {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('Add optional parameters'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                TextField(
                  controller: maxWidthController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                      hintText: 'Enter maxWidth if desired'),
                ),
                TextField(
                  controller: maxHeightController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                      hintText: 'Enter maxHeight if desired'),
                ),
                TextField(
                  controller: qualityController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                      hintText: 'Enter quality if desired'),
                ),
              ],
            ),
            actions: <Widget>[
              TextButton(
                child: const Text('CANCEL'),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
              TextButton(
                  child: const Text('PICK'),
                  onPressed: () {
                    final double? width = maxWidthController.text.isNotEmpty
                        ? double.parse(maxWidthController.text)
                        : null;
                    final double? height = maxHeightController.text.isNotEmpty
                        ? double.parse(maxHeightController.text)
                        : null;
                    final int? quality = qualityController.text.isNotEmpty
                        ? int.parse(qualityController.text)
                        : null;
                    onPick(width, height, quality);
                    Navigator.of(context).pop();
                  }),
            ],
          );
        });
  }

  Future<void> _onImageButtonPressed(
    ImageSource source, {
    required BuildContext context,
    bool isMultiImage = false,
    bool isMedia = false,
  }) async {
    if (context.mounted) {
      await _displayPickImageDialog(context,
          (double? maxWidth, double? maxHeight, int? quality) async {
        try {
          final List<XFile> pickedFileList = isMedia
              ? await _picker.pickMultipleMedia(
                  maxWidth: maxWidth,
                  maxHeight: maxHeight,
                  imageQuality: quality,
                )
              : await _picker.pickMultiImage(
                  maxWidth: maxWidth,
                  maxHeight: maxHeight,
                  imageQuality: quality,
                );
          setState(() {
            _mediaFileList = pickedFileList;
            _uploadStatus = pickedFileList.map((e) => false).toList();
            var random = Random();
            List.generate(pickedFileList.length, (index) {
              int randomNumber = random.nextInt(100) + 500;
              Timer(Duration(milliseconds: randomNumber), () {
                setState(() {
                  _uploadStatus[index] = true;
                });
              });
            });

            print('success === ${_mediaFileList.toString()}');
          });
        } catch (e) {
          setState(() {
            _pickImageError = e;
            print('err === ${_pickImageError.toString()}');
          });
        }
      });
    }
  }

  void _openDatePicker() {
    openModal(
      context,
      '날짜 선택',
      Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(children: [
            CalendarDatePicker2(
              config: CalendarDatePicker2Config(
                calendarType: CalendarDatePicker2Type.single,
              ),
              value: [_date],
              onValueChanged: (dates) {
                setState(() {
                  _date = dates[0]!;
                  _dateIsSelected = true;
                });
              },
            ),
            BaseButtonComp(
                onClicked: () => Navigator.of(context).pop(),
                label: '확인',
                iconColor: gray3Color,
                bgColor: mainColor)
          ])),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GalleryBaseScreen(
        title: '여행 기억하기',
        child: Column(
          children: [
            GestureDetector(
              // 이미지 업로드 Component
              onTapDown: (v) {
                print('start === upload');
                _onImageButtonPressed(
                  ImageSource.gallery,
                  context: context,
                  isMultiImage: true,
                );
              },
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.width,
                decoration: ShapeDecoration(
                  color: gray3Color,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(width: 1, color: subColor),
                    borderRadius: BorderRadius.all(
                      Radius.circular(10.0),
                    ),
                  ),
                ),
                child: Center(
                  child: _mediaFileList != null && _mediaFileList!.isNotEmpty
                      ? Image.file(File(_mediaFileList![0].path)) // PageView
                      : SizedBox(
                          width: MediaQuery.of(context).size.width / 2,
                          child: BaseButtonComp(
                            onClicked: () {
                              print('image upload');
                              _onImageButtonPressed(
                                ImageSource.gallery,
                                context: context,
                                isMultiImage: true,
                              );
                            },
                            label: 'File Upload',
                            iconColor: gray3Color,
                            imagePath: Icons.cloud_upload_rounded,
                            bgColor: mainColor,
                          )),
                ),
              ),
            ),
            SizedBox(height: 12.0),
            // upload status
            Visibility(
                visible: _uploadStatus.isNotEmpty,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Uploading Memories...',
                      style: TextStyle(color: gray1Color),
                    ),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(50.0),
                      child: Stack(
                        children: [
                          Container(
                            width: MediaQuery.of(context).size.width,
                            height: 18.0,
                            color: gray2Color,
                          ),
                          Container(
                            width: MediaQuery.of(context).size.width /
                                _uploadStatus.length *
                                _uploadStatus
                                    .where((element) => element == true)
                                    .length,
                            height: 18.0,
                            color: mainColor,
                          )
                        ],
                      ),
                    ),
                    Text(
                      '${_uploadStatus.where((element) => element == true).length} of ${_uploadStatus.length}',
                      style: TextStyle(color: gray2Color),
                    ),
                  ],
                )),
            SizedBox(height: 12.0),
            // create mode, detail mode
            BoardingPass(
              isForm: true,
              openModal: _openDatePicker,
              date: _date.toString(),
            ),
            SizedBox(height: 12.0),
            BaseButtonComp(
                onClicked: () {},
                label: '추억 남기기',
                iconColor: gray3Color,
                bgColor: _dateIsSelected &&
                        _uploadStatus
                            .where((element) => element == true)
                            .isNotEmpty
                    ? mainColor
                    : gray2Color)
          ],
        ));
  }
}
