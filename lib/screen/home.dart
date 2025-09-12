import 'package:flutter/material.dart';
import '../models/shirt.dart';
import 'insert.dart';
import 'detail_page.dart'; // << เพิ่มไฟล์หน้ารายละเอียด

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Shirt> _products = [
    Shirt(
      name: "Polo Breeze",
      brand: "Uniqlo",
      type: ProductType.polo,
      size: ShirtSize.m,
      chest: 38,
      price: 590,
      image:
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcREB-_k1bZuH6dRGBNh0HzfnIT_t9UcpbCf4WxFRESjvt8z148ZNhv8Ectj8Gzhyru97wA&usqp=CAU",
    ),  
    Shirt(
      name: "เสื้อแขนยาว",
      brand: "H&M",
      type: ProductType.longSleeve,
      size: ShirtSize.l,
      chest: 40,
      price: 899,
      image:
          "https://d29c1z66frfv6c.cloudfront.net/pub/media/catalog/product/medium/bf6ccab6cd9309bebe04b25b309336a5d5a526b6_xxl-1.jpg",
    ),
    Shirt(
      name: "เสื้อเชิทผ้าลื่น",
      brand: "ZARA",
      type: ProductType.shirt,
      size: ShirtSize.m,
      chest: 34,
      price: 1890,
      image:
          "https://static.zara.net/assets/public/7833/14d3/30e544fab6b1/04eb629ed345/07969250716-a1/07969250716-a1.jpg?ts=1757507637789&w=262",
    ),
    Shirt(
      name: "ชุดออกกำลังกาย",
      brand: "Nike",
      type:ProductType.shirt,
      size: ShirtSize.m,
      chest: 34,
      price: 1500,
      image:
          "https://static.nike.com/a/images/c_limit,w_592,f_auto/t_product_v1/760d44e3-91b8-4fe5-a3b9-29fa63a319a5/AS+W+NK+SWIFT+DF+UV+HZ+TOP.png",
    ),
    Shirt(
      name: "โปโล",
      brand: "puma",
      type:ProductType.polo,
      size: ShirtSize.m,
      chest: 34,
      price: 890,
      image:
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSPl-1mOoYk7XJFwtuV_EoHwR9Me-HwH0hF4Q&s",
    ),
Shirt(
      name: "เดรส",
      brand: "Adida",
      type:ProductType.dress,
      size: ShirtSize.m,
      chest: 34,
      price: 2000,
      image:
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCoIQf25oD64Q6CrLpY0UZg0yxmb5VGtRR7w&s",
    ),
    Shirt(
      name: "เสื้อเเขนสั้น",
      brand: "nike",
      type:ProductType.shortSleeve,
      size: ShirtSize.m,
      chest: 34,
      price: 830,
      image:
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpGL4oskrey_m1xSv6kUia90nBiinB_-H1fA&s",
    ),
    Shirt(
      name: "เสื้อเชิต",
      brand: "uniqio",
      type:ProductType.shirt,
      size: ShirtSize.m,
      chest: 34,
      price: 540,
      image:
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT1ryz8ZlKcc197tYlIgs7_6qYt4iR9fQrBDA&s",
    )
  ];

  // helper: เลือกโหลดรูปจาก URL หรือ asset
  Widget _buildThumb(String path) {
    if (path.startsWith('http')) {
      return Image.network(
        path,
        width: 60,
        height: 60,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => const Icon(Icons.image, size: 50),
      );
    }
    return Image.asset(path, width: 60, height: 60, fit: BoxFit.cover);
  }

  void _openDetail(Shirt s) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailPage(shirt: s)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("CET STORE 103")),
      body: _products.isEmpty
          ? const Center(child: Text("ยังไม่มีสินค้า"))
          : ListView.builder(
              itemCount: _products.length,
              itemBuilder: (context, index) {
                final p = _products[index];
                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    // ✅ แตะรูปเพื่อไปหน้า Detail
                    leading: InkWell(
                      onTap: () => _openDetail(p),
                      borderRadius: BorderRadius.circular(8),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: _buildThumb(p.image),
                      ),
                    ),
                    title: Text(p.name),
                    subtitle: Text(
                        "${p.brand} | ${getType(p.type)} | ${getSize(p.size)} | อก ${p.chest}\""),
                    trailing: Text("฿${p.price.toStringAsFixed(0)}"),
                    // แตะแถวทั้งแถวก็ไปได้เช่นกัน
                    onTap: () => _openDetail(p),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final newProduct = await Navigator.push<Shirt>(
            context,
            MaterialPageRoute(builder: (_) => const InsertPage()),
          );
          if (newProduct != null) {
            setState(() => _products.add(newProduct));
          }
        },
      ),
    );
  }
}
