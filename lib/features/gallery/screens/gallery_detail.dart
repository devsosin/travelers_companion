import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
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

class LoggingCacheManager extends CacheManager {
  static const key = 'photoCache';

  static final LoggingCacheManager _instance = LoggingCacheManager._();

  factory LoggingCacheManager() {
    return _instance;
  }

  LoggingCacheManager._()
      : super(Config(
          key,
          stalePeriod: const Duration(days: 15),
          maxNrOfCacheObjects: 100,
          repo: JsonCacheInfoRepository(databaseName: key),
          fileService: HttpFileService(),
        ));

  // @override
  // Stream<FileResponse> getFileStream(String url,
  //     {Map<String, String>? headers, String? key, bool withProgress = false}) {
  //   return super
  //       .getFileStream(url, headers: headers, withProgress: withProgress)
  //       .map((fileResponse) {
  //     if (fileResponse is FileInfo) {
  //       print("Loaded from cache: $url");
  //     } else if (fileResponse is DownloadProgress) {
  //       print("Download progress: $url ${fileResponse.progress! * 100}%");
  //     } else {
  //       print("Loaded from network: $url");
  //     }
  //     return fileResponse;
  //   });
  // }
}

class _GalleryState extends State<GalleryDetailScreen> {
  final galleryController = GalleryController(GalleryService());
  Gallery? gallery;
  List<Image>? images;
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

  Future<void> preloadImages(
      BuildContext context, List<dynamic> imageUrls) async {
    List<Image> loadedImages = [];
    for (var imageUrl in imageUrls) {
      Image image = Image(
        image: CachedNetworkImageProvider(imageUrl,
            cacheManager: LoggingCacheManager()),
        fit: BoxFit.cover,
      );
      await precacheImage(image.image, context); // 이미지를 캐시에 로드
      loadedImages.add(image); // 로드된 이미지를 리스트에 추가
    }
    setState(() {
      images = loadedImages; // 상태 업데이트
    });

    startSlide();
  }

  void getGallery() async {
    try {
      var response = await galleryController.getGallery(widget.galleryId);
      if (response != null) {
        setState(() {
          gallery = response.toEntity();
        });
        await preloadImages(context,
            gallery!.photos.map((photo) => '$_imageHost/w600/$photo').toList());
      } else {
        // 적절한 에러 핸들링을 여기에 추가하십시오.
        print("Gallery data is null.");
      }
    } catch (e) {
      // 예외 처리
      print("Failed to load gallery: $e");
    }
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
        // 제목 받아와서 처리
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
                            child: images != null ? images![index] : null,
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
