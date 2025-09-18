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
          "https://image.uniqlo.com/UQ/ST3/th/imagesgoods/478788/sub/thgoods_478788_sub2_3x4.jpg?width=369",
      imageBack:
          "https://api.fastretailing.com/ugc/v1/uq/gl/OFFICIAL_IMAGES/250423041544_official_styling_130016097_c-480-640",
    ),
    Shirt(
      name: "เสื้อแขนยาว",
      brand: "H&M",
      type: ProductType.longSleeve,
      size: ShirtSize.l,
      chest: 40,
      price: 899,
      image:
          "https://d29c1z66frfv6c.cloudfront.net/pub/media/catalog/product/zoom/6d3df4ac85ab6c7d111dae8d4c63c89cc8bdc07e_xxl-1.jpg",
      imageBack:
          "https://static.hm.com/assets/hm/2c/b5/2cb5c4a4c55cc8a8b30e37c8e1c8fa1c1e1a6df2.jpg",
    ),
    Shirt(
      name: "เสื้อเชิทผ้าลื่น",
      brand: "ZARA",
      type: ProductType.shirt,
      size: ShirtSize.m,
      chest: 34,
      price: 1890,
      image:
          "https://static.zara.net/assets/public/9075/c759/d1d2481783d3/9a02d3a5c9b0/08892922250-p/08892922250-p.jpg?ts=1757605358760&w=1024",
      imageBack:
          "https://static.zara.net/assets/public/50f6/8c3e/02e24dfa97c9/e5e1822b2305/08892922250-a5/08892922250-a5.jpg?ts=1757605358600&w=750",
    ),
    Shirt(
      name: "ชุดออกกำลังกาย",
      brand: "Nike",
      type: ProductType.shirt,
      size: ShirtSize.m,
      chest: 34,
      price: 1600,
      image:
          "https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/866d4396-5e39-4e9f-99d4-b6c07006382f/FCB+M+NK+DF+STRK+SHORT+KZ+3R.png",
      imageBack:
          "https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/91285171-c005-45fa-8414-cd39177989bc/FCB+M+NK+DF+STRK+SHORT+KZ+3R.png",
    ),
    Shirt(
      name: "โปโล",
      brand: "puma",
      type: ProductType.polo,
      size: ShirtSize.m,
      chest: 34,
      price: 890,
      image:
          "https://assets.central.co.th//adobe/dynamicmedia/deliver/dm-aid--3ae434c4-4081-4590-a2e7-ee92ff4a5edf/puma-menpoloshirtessentials-cds97330332-1.jpg?quality=85&preferwebp=true&width=550",
      imageBack:
          "https://cx.lnwfile.com/_/cx/_raw/ca/el/iv.jpg",
    ),
    Shirt(
      name: "เดรส",
      brand: "Adida",
      type: ProductType.dress,
      size: ShirtSize.m,
      chest: 34,
      price: 2000,
      image:
          "https://assets.adidas.com/images/w_600,f_auto,q_auto/ff436265c60a4e4598891f22660e5948_9366/Adicolor_3-Stripes_JD4619_21_model.jpg",
      imageBack:
          "https://assets.laboutiqueofficielle.com/w_450,q_auto,f_auto/media/products/2024/12/06/adidas_446494_JD4619_20241211T152003_06.jpg",
    ),
    Shirt(
      name: "เสื้อเเขนสั้น",
      brand: "nike",
      type: ProductType.shortSleeve,
      size: ShirtSize.m,
      chest: 34,
      price: 830,
      image:
          "https://static.nike.com/a/images/t_default/a790089a-411a-45ff-9d9a-85db267f218c/AS+M+NK+DF+READY+SS.png",
      imageBack:
          "https://static.nike.com/a/images/c_limit,w_592,f_auto/t_product_v1/2243b9bb-b137-4d7e-bf6c-fa6933b86a63/AS+U+NSW+TEE+M90+OC+REMIX.png",
    ),
    Shirt(
      name: "เสื้อเชิต",
      brand: "uniqio",
      type: ProductType.shirt,
      size: ShirtSize.m,
      chest: 34,
      price: 540,
      image:
          "https://image.uniqlo.com/UQ/ST3/th/imagesgoods/483101/item/thgoods_56_483101_3x4.jpg?width=288",
      imageBack:
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQEP2Al6Ci6WrZl3qSlXMH1IQwTk73-Qu4noj6gc-I48BJZiQ6IHHuhVI8oKTqTYCyjPyI&usqp=CAU",
    ),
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

  // ✅ mapping brand -> logo url
  final Map<String, String> brandLogos = {
    "Uniqlo":
        "https://notebookspec.com/web/wp-content/uploads/2014/05/Screen-Shot-2557-05-16-at-12.13.05-PM.png",
    "uniqio":
        "https://notebookspec.com/web/wp-content/uploads/2014/05/Screen-Shot-2557-05-16-at-12.13.05-PM.png",
    "H&M":
        "https://upload.wikimedia.org/wikipedia/commons/thumb/5/53/H%26M-Logo.svg/1280px-H%26M-Logo.svg.png",
    "ZARA":
        "https://assets.brandinside.asia/uploads/2019/01/https-_hypebeast.com_image_2019_01_zara-unexpectedly-changes-its-logo-0a-e1548870199112.jpg",
    "Nike": "https://www.design365days.com/UploadFile/Blog/blog_603654686.png",
    "nike": "https://www.design365days.com/UploadFile/Blog/blog_603654686.png",
    "puma":
        "https://e7.pngegg.com/pngimages/102/205/png-clipart-puma-logo-clothing-design-mammal-cat-like-mammal.png",
    "Adida":
        "https://upload.wikimedia.org/wikipedia/commons/2/20/Adidas_Logo.svg",
  };

  void _openDetail(Shirt s) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailPage(shirt: s)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 250, 171, 91), // พื้นหลังส้มอ่อน
        title: const Align(
          alignment: Alignment.centerRight, // ชิดขวา
          child: Text(
            "CET STORE 103",
            style: TextStyle(
              fontWeight: FontWeight.bold, // ตัวหนา
              fontSize: 20,
              color: Colors.black, // สีดำ
            ),
          ),
        ),
      ),
      body: _products.isEmpty
          ? const Center(child: Text("ยังไม่มีสินค้า"))
          : ListView.builder(
              itemCount: _products.length,
              itemBuilder: (context, index) {
                final p = _products[index];
                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    leading: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: _buildThumb(p.image),
                        ),
                        const SizedBox(width: 6),
                        Image.network(
                          brandLogos[p.brand] ?? "",
                          width: 26,
                          height: 26,
                          errorBuilder: (_, __, ___) =>
                              const Icon(Icons.store, size: 20),
                        ),
                      ],
                    ),
                    title: Text(p.name),
                    subtitle: Text(
                      "${p.brand} | ${getType(p.type)} | ${getSize(p.size)} | อก ${p.chest}\"",
                    ),
                    trailing: Text("฿${p.price.toStringAsFixed(0)}"),
                    onTap: () => _openDetail(p),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orangeAccent,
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
