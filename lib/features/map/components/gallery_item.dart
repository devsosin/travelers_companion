import 'package:flutter/material.dart';
import 'package:travelers_companion/features/gallery/screens/gallery_detail.dart';
import 'package:travelers_companion/global/constants/colors.dart';

class GalleryItem extends StatelessWidget {
  final String _title = '오사카';
  final String _date = '2011.09';
  final String _imagePath = 'assets/samples/test.png';

  const GalleryItem({super.key});

  // 갤러리 상세 화면으로 이동하는 함수
  void _openGalleryDetailScreen(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => GalleryDetailScreen()),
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
                      child: Image.asset(_imagePath),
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
                            _title,
                            textAlign: TextAlign.left,
                            style: TextStyle(
                                fontSize: 18.0,
                                fontWeight: FontWeight.bold,
                                color: gray0Color),
                          ),
                          SizedBox(height: 6.0),
                          Text(
                            _date,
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
