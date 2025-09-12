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
  String _image = "";

  final List<String> brands = ["Nike", "Adidas", "Puma", "Uniqlo", "ZARA", "H&M"];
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
              TextFormField(
                decoration: const InputDecoration(labelText: "URL รูปภาพ"),
                onSaved: (v) => _image = v ?? "",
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
                        image: _image,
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
