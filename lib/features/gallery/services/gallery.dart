import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

import 'package:travelers_companion/features/gallery/model/gallery_req.dart';
import 'package:travelers_companion/features/gallery/model/gallery_res.dart';
import 'package:travelers_companion/features/gallery/model/photo_res.dart';
import 'package:travelers_companion/global/services/api.dart';

class GalleryService extends ApiService {
  Future<GalleryListResponse?> getGalleries(String token) async {
    final url = "$host/galleries";

    var response = await http.get(
      Uri.parse(url),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token'
      },
    ).timeout(Duration(seconds: 5));

    if (response.statusCode == 200) {
      print(response.body);
      final List<dynamic> json = jsonDecode(response.body);
      print(json.toString());
      return GalleryListResponse.fromJson(json);
    } else if (response.statusCode == 401) {
      print('user not logined');
    } else {
      print('response body --- ${response.statusCode}');
      throw Exception('get gallery list failed');
    }
  }

  Future<GalleryResponse?> getGallery(String token, String galleryId) async {
    final url = "$host/galleries/$galleryId";

    var response = await http.get(
      Uri.parse(url),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token'
      },
    ).timeout(Duration(seconds: 5));

    if (response.statusCode == 200) {
      print(response.body);
      final Map<String, dynamic> json = jsonDecode(response.body);
      print(json.toString());
      return GalleryResponse.fromJson(json);
    } else if (response.statusCode == 401) {
      print('user not logined');
    } else {
      print('response body --- ${response.statusCode}');
      throw Exception('get gallery failed');
    }
  }

  Future<void> createGallery(GalleryCreateReq req, String token) async {
    final url = "$host/galleries";

    Map<String, dynamic> body = req.toJson();

    var response = await http
        .post(Uri.parse(url),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token'
            },
            body: jsonEncode(body))
        .timeout(Duration(seconds: 5));

    if (response.statusCode == 201) {
      print("gallery created");
      // gallery res
      final Map<String, dynamic> json = jsonDecode(response.body);
      print(json.toString());
    } else {
      print('response body --- ${response.statusCode}');
      throw Exception('create gallery failed');
    }
  }

  Future<PresignedListResponse> getPresignedUrls(
      List<String> contentTypes, String token) async {
    final url = "$host/photos/presigned";

    var response = await http
        .post(Uri.parse(url),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token'
            },
            body: jsonEncode({'content_types': contentTypes}))
        .timeout(Duration(seconds: 5));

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
