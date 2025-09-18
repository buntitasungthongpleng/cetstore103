enum ProductType { polo, shortSleeve, longSleeve, dress, shirt }
enum ShirtSize { s, m, l, xl, x2l, x3l }

String getType(ProductType t) {
  switch (t) {
    case ProductType.polo:
      return "โปโล";
    case ProductType.shortSleeve:
      return "เชิ้ตแขนสั้น";
    case ProductType.longSleeve:
      return "เชิ้ตแขนยาว";
    case ProductType.dress:
      return "ชุดเดรส";
    case ProductType.shirt:
      return "ชุดเซ็ท";
  }
}

String getSize(ShirtSize s) {
  switch (s) {
    case ShirtSize.s:
      return "S";
    case ShirtSize.m:
      return "M";
    case ShirtSize.l:
      return "L";
    case ShirtSize.xl:
      return "XL";
    case ShirtSize.x2l:
      return "2XL";
    case ShirtSize.x3l:
      return "3XL";
  }
}

class Shirt {
  final String name;
  final String brand;
  final ProductType type;
  final ShirtSize size;
  final int chest;
  final double price;
  final String image;      
  final String? imageBack;  

  Shirt({
    required this.name,
    required this.brand,
    required this.type,
    required this.size,
    required this.chest,
    required this.price,
    required this.image,
    this.imageBack,          
  });
}
