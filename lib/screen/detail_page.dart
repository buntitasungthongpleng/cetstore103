import 'package:flutter/material.dart';
import '../models/shirt.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({super.key, required this.shirt});
  final Shirt shirt;

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late ShirtSize _selectedSize;
  late int _chest;
  late double _price;

  // ข้อมูลไซส์ → รอบอก & ราคา
  final Map<ShirtSize, Map<String, dynamic>> sizeData = {
    ShirtSize.s: {"chest": 34, "price": 490.0},
    ShirtSize.m: {"chest": 38, "price": 590.0},
    ShirtSize.l: {"chest": 40, "price": 690.0},
    ShirtSize.xl: {"chest": 44, "price": 790.0},
    ShirtSize.x2l: {"chest": 46, "price": 890.0},
    ShirtSize.x3l: {"chest": 48, "price": 990.0},
  };

  @override
  void initState() {
    super.initState();
    _selectedSize = widget.shirt.size;
    _chest = sizeData[_selectedSize]!["chest"];
    _price = sizeData[_selectedSize]!["price"];
  }

  Widget _buildImage(String path) {
    if (path.startsWith('http')) {
      return Image.network(
        path,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => const Icon(Icons.image, size: 80),
      );
    }
    return Image.asset(path, fit: BoxFit.cover);
  }

  Widget _buildSizeSelector() {
    return Wrap(
      spacing: 8,
      children: ShirtSize.values.map((s) {
        final isSelected = _selectedSize == s;
        return ChoiceChip(
          label: Text(getSize(s)),
          selected: isSelected,
          onSelected: (_) {
            setState(() {
              _selectedSize = s;
              _chest = sizeData[s]!["chest"];
              _price = sizeData[s]!["price"];
            });
          },
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final shirt = widget.shirt;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 250, 171, 91),
        title: Text(shirt.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ แสดงรูป 2 รูป (ด้านหน้า + ด้านหลัง)
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: _buildImage(shirt.image),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: _buildImage(
                      shirt.imageBack ?? shirt.image, // ใช้ imageBack ถ้ามี
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            Text(
              shirt.name,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(shirt.brand, style: const TextStyle(color: Colors.black54)),
            Text(getType(shirt.type),
                style: const TextStyle(color: Colors.black54)),

            const SizedBox(height: 16),
            const Text("เลือกไซส์",
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            _buildSizeSelector(),

            const SizedBox(height: 16),
            Chip(label: Text('อก $_chest"')),

            const SizedBox(height: 12),
            Text(
              "ราคา: ฿${_price.toStringAsFixed(0)}",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Colors.deepPurple,
              ),
            ),

            const Spacer(),
            FilledButton.icon(
              onPressed: () {
                Navigator.pop(context, {
                  "size": _selectedSize,
                  "chest": _chest,
                  "price": _price,
                });
              },
              icon: const Icon(Icons.check),
              label: Text(
                "ยืนยันไซส์ ${getSize(_selectedSize)} - อก $_chest\" - ฿${_price.toStringAsFixed(0)}",
              ),
            )
          ],
        ),
      ),
    );
  }
}
