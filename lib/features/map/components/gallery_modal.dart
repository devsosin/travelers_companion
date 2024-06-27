import 'package:flutter/material.dart';
import 'package:travelers_companion/global/constants/styles.dart';
import 'package:travelers_companion/global/constants/texts.dart';

import 'gallery_list.dart';
import 'gallery_filter.dart';

class GalleryModal extends StatefulWidget {
  double modalWidth;
  double modalHeight;
  void Function() closeModal;

  GalleryModal({
    super.key,
    required this.closeModal,
    this.modalWidth = 0.0,
    this.modalHeight = 0.0,
  });

  @override
  _ModalState createState() => _ModalState();
}

class _ModalState extends State<GalleryModal> {
  bool _isFilter = false;
  bool _isShow = false;

  @override
  void didUpdateWidget(covariant GalleryModal oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.modalWidth != widget.modalWidth) {
      setState(() {
        _isShow = !_isShow;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      width: widget.modalWidth,
      height: widget.modalHeight,
      duration: const Duration(milliseconds: 300),
      curve: Curves.fastOutSlowIn,
      padding: EdgeInsets.all(5.0),
      child: Container(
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
        child: Column(
          children: [
            // 메뉴바
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                    onPressed: () {
                      setState(() {
                        _isFilter = !_isFilter;
                      });
                    },
                    icon: Icon(_isFilter
                        ? Icons.arrow_back_ios_outlined
                        : Icons.filter_alt)),
                Text(
                  _isFilter ? guides.filterLabel : 'Trip Memory',
                  style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
                ),
                IconButton(
                    onPressed: widget.closeModal, icon: Icon(Icons.close)),
              ],
            ),
            // 내용
            Expanded(
              child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: _isFilter
                      ? GalleryFilter(onSetup: () {
                          setState(() {
                            _isFilter = !_isFilter;
                          });

                          // getGalleryItems()
                        })
                      : GalleryList(isShow: _isShow)),
            )
          ],
        ),
      ),
    );
  }
}
