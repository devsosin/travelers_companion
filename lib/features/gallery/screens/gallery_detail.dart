import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../controllers/gallery.dart';
import '../model/gallery.dart';
import '../services/gallery.dart';

import '../components/boarding_pass.dart';
import 'gallery_base.dart';

class GalleryDetailScreen extends StatefulWidget {
  String galleryId;
  GalleryDetailScreen({super.key, required this.galleryId});

  @override
  _GalleryState createState() => _GalleryState();
}

class _GalleryState extends State<GalleryDetailScreen> {
  final galleryController = GalleryController(GalleryService());
  Gallery? gallery;
  final _pageController = PageController();
  Timer? _timer;
  int _curPage = 0;
  bool _isSlide = true;

  final String _imageHost = dotenv.env['IMAGE_HOST']!;

  @override
  void initState() {
    super.initState();
    getGallery();
  }

  // 왜 안불러와지지..? 이미지 크기가 너무 큰가
  void getGallery() async {
    galleryController.getGallery(widget.galleryId).then((e) => setState(() {
          gallery = e?.toEntity();
          startSlide();
        }));
  }

  void startSlide() {
    // 자동 슬라이드 기능을 위한 타이머 설정
    _timer = Timer.periodic(Duration(milliseconds: 1000), (Timer timer) {
      if (_pageController.hasClients) {
        setState(() {
          _curPage = _curPage + 1;
          if (_curPage == gallery?.photos.length) {
            _curPage = 0; // 마지막 이미지에서 다시 첫 번째 이미지로 롤오버
          }
        });
        _pageController.animateToPage(
          _curPage,
          duration: Duration(microseconds: 1),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose(); // 페이지 컨트롤러 리소스 해제
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GalleryBaseScreen(
        title: '여행 메모리 #1',
        child: Column(
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.width,
              child: GestureDetector(
                onTapDown: (v) {
                  setState(() {
                    _isSlide = !_isSlide;
                    if (_isSlide) {
                      startSlide();
                    } else {
                      _timer?.cancel();
                    }
                  });
                },
                child: PageView.builder(
                  // 빈 박스가 아니라 이미지가 없습니다 처리
                  controller: _pageController,
                  itemCount: gallery != null ? gallery?.photos.length : 0,
                  itemBuilder: (context, index) {
                    // 이미지 다 불러올때까지 기다렸다가..
                    return gallery != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(20.0),
                            child: Image(
                              image: CachedNetworkImageProvider(
                                // imageUrl:
                                '$_imageHost/w600/${gallery!.photos[index]}',
                                // placeholder: (context, url) =>
                                //     CircularProgressIndicator(),
                                // errorWidget: (context, url, error) =>
                                //     Icon(Icons.error),
                              ),
                            ),
                          )
                        : null;
                  },
                ),
              ),
            ),
            SizedBox(height: 12.0),
            BoardingPass(gallery: gallery),
          ],
        ));
  }
}
