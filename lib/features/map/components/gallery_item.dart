import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:travelers_companion/features/gallery/screens/gallery_detail.dart';
import 'package:travelers_companion/global/constants/colors.dart';

import '../../gallery/model/gallery.dart';

class GalleryItem extends StatelessWidget {
  final String _imagePath = 'assets/samples/test.png';
  final String _imageHost = dotenv.env['IMAGE_HOST']!;

  Gallery gallery;

  GalleryItem({super.key, required this.gallery});

  // 갤러리 상세 화면으로 이동하는 함수
  void _openGalleryDetailScreen(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
          builder: (context) => GalleryDetailScreen(galleryId: gallery.id)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: () {
          _openGalleryDetailScreen(context);
        }, // 갤러리페이지 이동
        child: SizedBox(
            width: 72,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Flexible(
                    flex: 72,
                    child: Container(
                      padding: EdgeInsets.all(2.0),
                      decoration: BoxDecoration(
                        color: subColor,
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        border: Border.all(
                          color: gray2Color,
                          width: 1,
                        ),
                      ),
                      child: Image(
                        image: CachedNetworkImageProvider(
                          // imageUrl:
                          '$_imageHost/w140/${gallery.photos[0]}',
                          // placeholder: (context, url) =>
                          //     CircularProgressIndicator(),
                          // errorWidget: (context, url, error) =>
                          //     Icon(Icons.error),
                        ),
                      ),
                    )),
                Flexible(
                    flex: 88,
                    child: Container(
                      padding: EdgeInsets.all(6.0),
                      decoration: BoxDecoration(
                        color: subColor,
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        border: Border.all(
                          color: gray2Color,
                          width: 1,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'FROM',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                                fontSize: 10.0,
                                fontWeight: FontWeight.bold,
                                color: gray1Color),
                          ),
                          Text(
                            gallery.location.city,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            textAlign: TextAlign.left,
                            style: TextStyle(
                                fontSize: 18.0,
                                fontWeight: FontWeight.bold,
                                color: gray0Color),
                          ),
                          SizedBox(height: 6.0),
                          Text(
                            gallery.traveledAt != null
                                ? '${gallery.traveledAt?.year.toString().padLeft(2, '0')}. ${gallery.traveledAt?.month.toString().padLeft(2, '0')}'
                                : '',
                            textAlign: TextAlign.right,
                            style: TextStyle(
                                fontSize: 14.0,
                                fontWeight: FontWeight.bold,
                                color: gray0Color),
                          )
                        ],
                      ),
                    ))
              ],
            )));
  }
}
