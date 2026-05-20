import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/schedule_model.dart';

class ScheduleService {
  static const String baseUrl =
      'http://10.0.2.2:3000/api/schedule'; // 10.0.2.2 cho máy ảo Android

  // Gọi API lấy lịch học
  Future<List<ScheduleItem>> fetchScheduleList(
    int tuanHoc, {
    int? lopHocId,
    int? nguoiDungId,
  }) async {
    String url = '$baseUrl/list?tuan_hoc=$tuanHoc';
    if (lopHocId != null) url += '&lop_hoc_id=$lopHocId';
    if (nguoiDungId != null) url += '&nguoi_dung_id=$nguoiDungId';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success'] == true) {
          List listData = data['data'];
          return listData.map((e) => ScheduleItem.fromJson(e)).toList();
        }
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  // Gọi API mượn phòng
  Future<bool> bookRoom(
    String ngayYeuCau,
    int nguoiDungId,
    int phongMayId,
  ) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/book'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'ngay_yeu_cau': ngayYeuCau,
          'nguoi_dung_id': nguoiDungId,
          'phong_may_id': phongMayId,
        }),
      );
      return response.statusCode == 201; // HTTP 201 Created
    } catch (e) {
      return false;
    }
  }
}
