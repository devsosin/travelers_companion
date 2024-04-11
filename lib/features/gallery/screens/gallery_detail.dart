import 'dart:async';

import 'package:flutter/material.dart';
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

  final List<String> imageUrls = [
    'https://picsum.photos/480',
    'https://picsum.photos/481',
    'https://picsum.photos/482',
    // 다른 이미지 URL 추가...
  ];
  @override
  void initState() {
    super.initState();
    startSlide();
    getGallery();
  }

  void getGallery() async {
    galleryController.getGallery(widget.galleryId).then((e) => setState(() {
          gallery = e?.toEntity();
        }));
  }

  void startSlide() {
    // 자동 슬라이드 기능을 위한 타이머 설정
    _timer = Timer.periodic(Duration(milliseconds: 1000), (Timer timer) {
      if (_pageController.hasClients) {
        setState(() {
          _curPage = _curPage + 1;
          if (_curPage == imageUrls.length) {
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
                  controller: _pageController,
                  itemCount: imageUrls.length,
                  itemBuilder: (context, index) {
                    return ClipRRect(
                        borderRadius: BorderRadius.circular(20.0),
                        child: Image.network(
                          imageUrls[index],
                          fit: BoxFit.cover,
                        ));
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
