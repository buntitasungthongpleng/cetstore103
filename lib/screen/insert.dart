import 'package:flutter/material.dart';
import '../models/shirt.dart';

class InsertPage extends StatefulWidget {
  const InsertPage({super.key});

  @override
  State<InsertPage> createState() => _InsertPageState();
}

class _InsertPageState extends State<InsertPage> {
  final _formKey = GlobalKey<FormState>();

  String? _name;
  String? _brand;
  ProductType _type = ProductType.polo;
  ShirtSize _size = ShirtSize.m;
  int _chest = 38;
  double _price = 0;
  String? _image;

  final List<String> brands = ["Nike", "Adidas", "Puma", "Uniqlo", "ZARA", "H&M"];

  // 🔹 ตัวเลือก URL รูปภาพ (แทนที่จะให้พิมพ์เอง)
  final List<String> imageOptions = [
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcREB-_k1bZuH6dRGBNh0HzfnIT_t9UcpbCf4WxFRESjvt8z148ZNhv8Ectj8Gzhyru97wA&usqp=CAU",
    "https://d29c1z66frfv6c.cloudfront.net/pub/media/catalog/product/medium/bf6ccab6cd9309bebe04b25b309336a5d5a526b6_xxl-1.jpg",
    "https://static.zara.net/assets/public/7833/14d3/30e544fab6b1/04eb629ed345/07969250716-a1/07969250716-a1.jpg?ts=1757507637789&w=262",
    "https://static.nike.com/a/images/c_limit,w_592,f_auto/t_product_v1/760d44e3-91b8-4fe5-a3b9-29fa63a319a5/AS+W+NK+SWIFT+DF+UV+HZ+TOP.png",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("เพิ่มสินค้า")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: "ชื่อสินค้า"),
                validator: (v) => v!.isEmpty ? "กรอกชื่อสินค้า" : null,
                onSaved: (v) => _name = v,
              ),
              DropdownButtonFormField(
                value: _brand,
                items: brands
                    .map((b) => DropdownMenuItem(value: b, child: Text(b)))
                    .toList(),
                onChanged: (v) => setState(() => _brand = v),
                decoration: const InputDecoration(labelText: "แบรนด์"),
                validator: (v) => v == null ? "เลือกแบรนด์" : null,
              ),
              DropdownButtonFormField(
                value: _type,
                items: ProductType.values
                    .map((t) =>
                        DropdownMenuItem(value: t, child: Text(getType(t))))
                    .toList(),
                onChanged: (v) => setState(() => _type = v!),
                decoration: const InputDecoration(labelText: "ประเภท"),
              ),
              DropdownButtonFormField(
                value: _size,
                items: ShirtSize.values
                    .map((s) =>
                        DropdownMenuItem(value: s, child: Text(getSize(s))))
                    .toList(),
                onChanged: (v) => setState(() => _size = v!),
                decoration: const InputDecoration(labelText: "ขนาด"),
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: "รอบอก (นิ้ว)"),
                keyboardType: TextInputType.number,
                onSaved: (v) => _chest = int.tryParse(v ?? "0") ?? 0,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: "ราคา"),
                keyboardType: TextInputType.number,
                onSaved: (v) => _price = double.tryParse(v ?? "0") ?? 0,
              ),

              // 🔹 เปลี่ยนจาก TextFormField -> Dropdown ให้เลือกรูป
              DropdownButtonFormField<String>(
                value: _image,
                decoration: const InputDecoration(labelText: "เลือกรูปภาพ"),
                items: imageOptions.map((img) {
                  return DropdownMenuItem(
                    value: img,
                    child: Row(
                      children: [
                        Image.network(img, width: 40, height: 40, fit: BoxFit.cover),
                        const SizedBox(width: 8),
                        Text(img.substring(0, 20) + "..."), // แสดงชื่อย่อ URL
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (val) => setState(() => _image = val),
                validator: (v) => v == null ? "เลือกรูปภาพ" : null,
              ),

              const SizedBox(height: 20),
              ElevatedButton(
                child: const Text("บันทึก"),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    Navigator.pop(
                      context,
                      Shirt(
                        name: _name!,
                        brand: _brand!,
                        type: _type,
                        size: _size,
                        chest: _chest,
                        price: _price,
                        image: _image!,
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
