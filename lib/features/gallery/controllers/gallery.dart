import 'package:image_picker/image_picker.dart';
import 'package:travelers_companion/features/gallery/model/photo_res.dart';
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

  Future<PresignedListResponse> getPresignedURls(
      List<String> contentTypes) async {
    String? token = await _secureTokenStorage.getToken();
    if (token == null) throw Future.error('no token');

    return await galleryService.getPresignedUrls(contentTypes, token);
  }

  Future<bool> putImageToS3(
      String presigned, String contentType, XFile file) async {
    await galleryService.putImageToS3(presigned, contentType, file);
    return true;
  }
}
