import 'package:flutter/material.dart';

import 'gallery_item.dart';

class GalleryList extends StatelessWidget {
  const GalleryList({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: const [
              GalleryItem(),
              SizedBox(width: 12.0),
              GalleryItem(),
              SizedBox(width: 12.0),
              GalleryItem(),
              SizedBox(width: 12.0),
            ]));
  }
}
