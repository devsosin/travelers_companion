import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

import 'package:travelers_companion/features/gallery/model/gallery_req.dart';
import 'package:travelers_companion/features/gallery/model/gallery_res.dart';
import 'package:travelers_companion/features/gallery/model/photo_res.dart';
import 'package:travelers_companion/global/services/api.dart';

class GalleryService extends AuthService {
  Future<GalleryListResponse> getGalleries() async {
    var response = await authenticatedGet("/galleries");

    if (response.statusCode == 200) {
      String utf8String = utf8.decode(response.bodyBytes);
      final List<dynamic> json = jsonDecode(utf8String);
      print('>>> get gallery $json');
      return GalleryListResponse.fromJson(json);
    } else if (response.statusCode == 401) {
      throw Exception('user not logined failed');
    } else {
      print('response body --- ${response.statusCode}');
      throw Exception('get gallery list failed');
    }
  }

  Future<GalleryResponse?> getGallery(String galleryId) async {
    var response = await authenticatedGet("/galleries/$galleryId");

    if (response.statusCode == 200) {
      String utf8String = utf8.decode(response.bodyBytes);
      final Map<String, dynamic> json = jsonDecode(utf8String);
      return GalleryResponse.fromJson(json);
    } else if (response.statusCode == 401) {
      throw Exception('user not logined failed');
    } else {
      print('response body --- ${response.statusCode}');
      throw Exception('get gallery failed');
    }
  }

  Future<void> createGallery(GalleryCreateReq req) async {
    var response = await authenticatedPost("/galleries", body: req.toJson());

    if (response.statusCode == 201) {
      print("gallery created");
      // gallery res
      String utf8String = utf8.decode(response.bodyBytes);
      final Map<String, dynamic> json = jsonDecode(utf8String);
      print(json.toString());
    } else {
      print('response body --- ${response.statusCode}');
      throw Exception('create gallery failed');
    }
  }

  Future<PresignedListResponse> getPresignedUrls(
      List<String> contentTypes) async {
    var response = await authenticatedPost("/photos/presigned",
        body: {'content_types': contentTypes});

    if (response.statusCode == 200) {
      print("get presigned url");
      // presigned urls
      final List<dynamic> json = jsonDecode(response.body);
      return PresignedListResponse.fromJson(json);
    } else {
      print('response code --- ${response.statusCode}');
      throw Exception('presigned failed');
    }
  }

  Future<void> putImageToS3(
      String presigned, String contentType, XFile file) async {
    var response = await http.put(Uri.parse(presigned),
        headers: {
          'Content-Type': contentType,
        },
        body: await file.readAsBytes());

    if (response.statusCode == 200) {
      print("image uploaded");
    } else {
      throw Exception('image upload failed');
    }
  }
}
