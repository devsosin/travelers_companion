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
    await galleryService.createGallery(req);
  }

  Future<GalleryListResponse?> getGalleries() async {
    return await galleryService.getGalleries();
  }

  Future<GalleryResponse?> getGallery(String galleryId) async {
    return await galleryService.getGallery(galleryId);
  }

  Future<PresignedListResponse> getPresignedURls(
      List<String> contentTypes) async {
    return await galleryService.getPresignedUrls(contentTypes);
  }

  Future<bool> putImageToS3(
      String presigned, String contentType, XFile file) async {
    await galleryService.putImageToS3(presigned, contentType, file);
    return true;
  }
}
