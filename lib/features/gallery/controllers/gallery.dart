import 'package:travelers_companion/global/modules/token.dart';

import '../model/gallery_req.dart';
import '../model/gallery_res.dart';
import '../services/gallery.dart';

class GalleryController {
  final GalleryService galleryService;
  final _secureTokenStorage = SecureTokenStorage();

  GalleryController(this.galleryService);

  Future<void> createGallery(GalleryCreateReq req) async {
    String? token = await _secureTokenStorage.getToken();
    if (token == null) throw Future.error('no token');

    await galleryService.createGallery(req, token);
  }

  Future<GalleryListResponse?> getGalleries() async {
    String? token = await _secureTokenStorage.getToken();
    if (token == null) throw Future.error('no token');

    return await galleryService.getGalleries(token);
  }

  Future<GalleryResponse?> getGallery(String galleryId) async {
    String? token = await _secureTokenStorage.getToken();
    if (token == null) throw Future.error('no token');

    return await galleryService.getGallery(token, galleryId);
  }
}
