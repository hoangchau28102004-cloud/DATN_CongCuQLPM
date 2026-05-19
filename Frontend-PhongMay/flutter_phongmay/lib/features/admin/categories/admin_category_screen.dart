// File: lib/features/admin/categories/admin_category_screen.dart
import 'package:flutter/material.dart';

class AdminCategoryScreen extends StatefulWidget {
  const AdminCategoryScreen({Key? key}) : super(key: key);

  @override
  _AdminCategoryScreenState createState() => _AdminCategoryScreenState();
}

class _AdminCategoryScreenState extends State<AdminCategoryScreen> {
  final Color primaryNavy = const Color(0xFF1D357A);
  
  // Dữ liệu giả lập cho Tab Thiết Bị
  final List<Map<String, dynamic>> _mockThietBi = [
    {'id': 1, 'ten_tb': 'Chuột máy tính Logitech', 'so_luong_tong': 20, 'so_luong_con': 15},
    {'id': 2, 'ten_tb': 'Bàn phím cơ DareU', 'so_luong_tong': 10, 'so_luong_con': 8},
    {'id': 3, 'ten_tb': 'Cáp chuyển đổi HDMI - VGA', 'so_luong_tong': 30, 'so_luong_con': 20},
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4, // 4 Tab: Lớp, Môn, Ca, Thiết bị
      child: Scaffold(
        backgroundColor: const Color(0xFFF4F5F9),
        appBar: AppBar(
          title: const Text('Quản Lý Danh Mục Cơ Bản', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          backgroundColor: primaryNavy,
          elevation: 0,
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          bottom: const TabBar(
            indicatorColor: Colors.white,
            indicatorWeight: 3,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white60,
            tabs: [
              Tab(text: 'THIẾT BỊ'),
              Tab(text: 'LỚP HỌC'),
              Tab(text: 'MÔN HỌC'),
              Tab(text: 'CA HỌC'),
            ],
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: TabBarView(
            children: [
              // Tab 1: Quản lý Thiết Bị (Ví dụ chi tiết)
              _buildCategoryTab('Thiết Bị', 'Tên thiết bị', _mockThietBi),
              // Tab 2, 3, 4: Giao diện tương tự cho Lớp, Môn, Ca học
              const Center(child: Text('Giao diện Quản lý Lớp học (Tương tự Thiết bị)')),
              const Center(child: Text('Giao diện Quản lý Môn học (Tương tự Thiết bị)')),
              const Center(child: Text('Giao diện Quản lý Ca học (Tương tự Thiết bị)')),
            ],
          ),
        ),
      ),
    );
  }

  // Hàm xây dựng khung giao diện chung cho từng Tab
  Widget _buildCategoryTab(String categoryName, String columnLabel, List<Map<String, dynamic>> data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Nút thêm mới vuông vức
        SizedBox(
          height: 45,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryNavy,
              shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            ),
            onPressed: () {
              // TODO: Hiện Popup thêm mới
            },
            icon: const Icon(Icons.add, color: Colors.white),
            label: Text('Thêm $categoryName', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ),
        const SizedBox(height: 16),
        
        // Bảng dữ liệu vuông vức
        Expanded(
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: const Color(0xFFD1D5DB)),
            ),
            child: SingleChildScrollView(
              child: DataTable(
                headingRowColor: MaterialStateProperty.all(Colors.grey.shade100),
                columns: [
                  const DataColumn(label: Text('ID', style: TextStyle(fontWeight: FontWeight.bold))),
                  DataColumn(label: Text(columnLabel, style: const TextStyle(fontWeight: FontWeight.bold))),
                  const DataColumn(label: Text('Tổng số lượng', style: TextStyle(fontWeight: FontWeight.bold))),
                  const DataColumn(label: Text('Thao tác', style: TextStyle(fontWeight: FontWeight.bold))),
                ],
                rows: data.map((item) {
                  return DataRow(cells: [
                    DataCell(Text(item['id'].toString())),
                    DataCell(Text(item['ten_tb'])),
                    DataCell(Text(item['so_luong_tong'].toString())),
                    DataCell(Row(
                      children: [
                        IconButton(icon: const Icon(Icons.edit, color: Colors.blue), onPressed: () {}),
                        IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () {}),
                      ],
                    )),
                  ]);
                }).toList(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}