import 'package:flutter/material.dart';

import 'package:travelers_companion/features/gallery/controllers/gallery.dart';
import 'package:travelers_companion/features/gallery/model/gallery.dart';
import 'package:travelers_companion/features/gallery/services/gallery.dart';

import 'gallery_item.dart';

class GalleryList extends StatefulWidget {
  bool isShow;
  GalleryList({super.key, this.isShow = false});

  _GalleryState createState() => _GalleryState();
}

class _GalleryState extends State<GalleryList> {
  final galleryController = GalleryController(GalleryService());
  List<Gallery> galleries = [];

  @override
  void initState() {
    super.initState();
  }

  void getGalleries() async {
    try {
      final galleryList = (await galleryController.getGalleries())?.galleries;
      if (galleryList == null) return;
      setState(() {
        galleries = galleryList;
      });
    } catch (e) {
      setState(() {
        galleries = [];
      });
    }
  }

  @override
  void didUpdateWidget(covariant GalleryList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isShow) {
      getGalleries();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: galleries
              .map((gallery) => Row(
                    children: [
                      GalleryItem(gallery: gallery),
                      SizedBox(
                        width: 12.0,
                      )
                    ],
                  ))
              .toList(),
        ));
  }
}
