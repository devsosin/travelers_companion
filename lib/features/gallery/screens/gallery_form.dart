import 'dart:io';
import 'dart:async';
import 'package:mime/mime.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:travelers_companion/features/map/model/location.dart';

import 'package:travelers_companion/global/components/buttons/base_button.dart';
import 'package:travelers_companion/global/components/modal/services/open_modal.dart';
import 'package:travelers_companion/global/constants/colors.dart';
import 'package:travelers_companion/global/constants/texts.dart';

import '../components/boarding_pass.dart';
import '../controllers/gallery.dart';
import '../model/gallery_req.dart';
import '../model/photo_res.dart';
import '../services/gallery.dart';
import 'gallery_base.dart';

typedef OnPickImageCallback = void Function(
    double? maxWidth, double? maxHeight, int? quality);

class GalleryFormScreen extends StatefulWidget {
  Location location;
  // 지역 정보 받아오기 (도시, 국가)
  GalleryFormScreen({super.key, required this.location});

  @override
  _GalleryState createState() => _GalleryState();
}

class _GalleryState extends State<GalleryFormScreen> {
  final galleryController = GalleryController(GalleryService());

  List<XFile>? _mediaFileList;
  List<String> _keys = [];
  DateTime _date = DateTime.now();
  bool _dateIsSelected = false;

  List<bool> _uploadStatus = [];

  dynamic _pickImageError;

  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _displayPickImageDialog(
      BuildContext context, OnPickImageCallback onPick) async {
    onPick(null, null, null);
  }

  Future<void> _uploadimages(List<XFile> pickedFileList) async {
    PresignedListResponse presignedUrls =
        await galleryController.getPresignedURls(
            pickedFileList.map((e) => e.name.split('.')[1]).toList());
    setState(() {
      _uploadStatus = presignedUrls.result.map((e) => false).toList();
      _keys = presignedUrls.result.map((e) => '').toList();
    });
    List.generate(presignedUrls.result.length, (index) {
      String presigned = presignedUrls.result[index].presigned;
      String contentType = lookupMimeType(pickedFileList[index].name)!;
      XFile file = pickedFileList[index];
      galleryController
          .putImageToS3(presigned, contentType, file)
          .then((value) => setState(() {
                _uploadStatus[index] = true;
                _keys[index] = presignedUrls.result[index].imageKey;
              }));
    });
  }

  Future<void> _onImageButtonPressed(
    ImageSource source, {
    required BuildContext context,
    bool isMultiImage = false,
  }) async {
    if (context.mounted) {
      await _displayPickImageDialog(context,
          (double? maxWidth, double? maxHeight, int? quality) async {
        try {
          final List<XFile> pickedFileList = await _picker.pickMultiImage(
            maxWidth: maxWidth,
            maxHeight: maxHeight,
            imageQuality: quality,
          );
          setState(() {
            // mimeType 없으면 파일에서 걸러내기
            _mediaFileList = pickedFileList
                .where((element) => lookupMimeType(element.name) != null)
                .toList();

            _uploadimages(pickedFileList);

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
      guides.galleryPageText.formDatePicker,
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
                label: guides.okBtnText,
                iconColor: gray3Color,
                bgColor: mainColor)
          ])),
    );
  }

  Future<void> _createGallery() async {
    if (_dateIsSelected && _uploadStatus.where((element) => !element).isEmpty) {
      GalleryCreateReq req = GalleryCreateReq(
          location: widget.location, photos: _keys, traveledAt: _date);
      try {
        await galleryController.createGallery(req);
        // 페이지 이동 -> 맵에서 해당 이미지 아이콘으로 불러오기
        Navigator.of(context).pop();
      } catch (e) {
        print(e);
      }
    } else {
      print('이미지랑 날짜 선택!');
    }
  }

  @override
  Widget build(BuildContext context) {
    print(widget.location.toJson());
    return GalleryBaseScreen(
        title: guides.galleryPageText.formTitle,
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
                              // print('image upload');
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
              date: _date.toIso8601String().split("T")[0],
              location: widget.location,
              isSelected: _dateIsSelected,
            ),
            SizedBox(height: 12.0),
            BaseButtonComp(
                onClicked: _createGallery,
                label: guides.galleryPageText.formCreateButton,
                iconColor: gray3Color,
                bgColor: _dateIsSelected &&
                        _uploadStatus.where((element) => !element).isEmpty
                    ? mainColor
                    : gray2Color)
          ],
        ));
  }
}
