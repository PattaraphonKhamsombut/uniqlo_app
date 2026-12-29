import 'package:flutter/material.dart';

void main() {
  runApp(const UniqloApp());
}

class UniqloApp extends StatelessWidget {
  const UniqloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UNIQLO Thailand',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF0000), // สีแดงเอกลักษณ์ของ Uniqlo
          primary: const Color(0xFFFF0000),
          surface: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
          scrolledUnderElevation: 1,
        ),
      ),
      home: const ProductListScreen(),
    );
  }
}

// โมเดลข้อมูลสินค้า
class Product {
  final String id;
  final String name;
  final String category;
  final double price;
  final String imageUrl;
  final String color;
  final String sizeRange;
  final bool isNew;
  bool isFavorite;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.imageUrl,
    required this.color,
    required this.sizeRange,
    this.isNew = false,
    this.isFavorite = false,
  });
}

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  // รายการสินค้า 20 รายการ พร้อมรูปภาพจริงจาก Unsplash
  final List<Product> _products = [
    Product(
      id: '465185',
      name: 'เสื้อยืดคอกลม AIRism Cotton ทรงหลวม',
      category: 'UNISEX',
      price: 590,
      imageUrl: 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?auto=format&fit=crop&w=500&q=80',
      color: '00 White',
      sizeRange: 'XS - 3XL',
      isNew: true,
    ),
    Product(
      id: '464937',
      name: 'เสื้อเชิ้ต Oxford ทรงเข้ารูป แขนยาว',
      category: 'MEN',
      price: 990,
      imageUrl: 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?auto=format&fit=crop&w=500&q=80',
      color: '62 Blue',
      sizeRange: 'S - XL',
    ),
    Product(
      id: '465734',
      name: 'เสื้อกันหนาว Ultra Light Down แจ็คเก็ต',
      category: 'WOMEN',
      price: 2490,
      imageUrl: 'https://images.unsplash.com/photo-1551028719-00167b16eac5?auto=format&fit=crop&w=500&q=80',
      color: '09 Black',
      sizeRange: 'XS - XXL',
      isNew: true,
    ),
    Product(
      id: '460318',
      name: 'กางเกงยีนส์ Selvedge Slim Fit',
      category: 'MEN',
      price: 1490,
      imageUrl: 'https://images.unsplash.com/photo-1542272604-787c3835535d?auto=format&fit=crop&w=500&q=80',
      color: '69 Navy',
      sizeRange: '28 - 36',
    ),
    Product(
      id: '461421',
      name: 'เสื้อสเวตเตอร์ผ้าแคชเมียร์ คอกลม',
      category: 'WOMEN',
      price: 2990,
      imageUrl: 'https://images.unsplash.com/photo-1576566588028-4147f3842f27?auto=format&fit=crop&w=500&q=80',
      color: '31 Beige',
      sizeRange: 'S - L',
    ),
    Product(
      id: '462910',
      name: 'เสื้อฮู้ดผ้าสเวต ทรงหลวม แขนยาว',
      category: 'UNISEX',
      price: 1290,
      imageUrl: 'https://images.unsplash.com/photo-1556821840-3a63f95609a7?auto=format&fit=crop&w=500&q=80',
      color: '03 Gray',
      sizeRange: 'XS - 3XL',
      isNew: true,
    ),
    Product(
      id: '464820',
      name: 'กางเกงชิโน่ Slim Fit ยืดหยุ่นได้',
      category: 'MEN',
      price: 1290,
      imageUrl: 'https://images.unsplash.com/photo-1473966968600-fa801b869a1a?auto=format&fit=crop&w=500&q=80',
      color: '32 Beige',
      sizeRange: '29 - 38',
    ),
    Product(
      id: '463112',
      name: 'เสื้อยืดคอกลม ผ้าคอตตอน 100% (Uniqlo U)',
      category: 'WOMEN',
      price: 390,
      imageUrl: 'https://images.unsplash.com/photo-1503341455253-b2e723bb3dbb?auto=format&fit=crop&w=500&q=80',
      color: '09 Black',
      sizeRange: 'XS - XL',
    ),
    Product(
      id: '465009',
      name: 'กางเกงขายาวจับจีบ Wide Fit',
      category: 'WOMEN',
      price: 1490,
      imageUrl: 'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?auto=format&fit=crop&w=500&q=80',
      color: '08 Dark Gray',
      sizeRange: 'S - XL',
      isNew: true,
    ),
    Product(
      id: '461888',
      name: 'เสื้อเชิ้ตผ้าลินินผสม แขนสั้น',
      category: 'MEN',
      price: 790,
      imageUrl: 'https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?auto=format&fit=crop&w=500&q=80',
      color: '00 White',
      sizeRange: 'S - XXL',
    ),
    Product(
      id: '466210',
      name: 'เสื้อคาร์ดิแกนผ้าถัก UV Protection',
      category: 'WOMEN',
      price: 990,
      imageUrl: 'https://images.unsplash.com/photo-1434389677669-e08b4cac3105?auto=format&fit=crop&w=500&q=80',
      color: '34 Brown',
      sizeRange: 'XS - XL',
    ),
    Product(
      id: '462450',
      name: 'กระเป๋าสะพายไหล่ทรงโค้ง (Round Mini Bag)',
      category: 'UNISEX',
      price: 590,
      imageUrl: 'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?auto=format&fit=crop&w=500&q=80',
      color: '01 Off White',
      sizeRange: 'ONE SIZE',
      isNew: true,
    ),
    Product(
      id: '463991',
      name: 'เสื้อโปโล AIRism Pique แขนสั้น',
      category: 'MEN',
      price: 790,
      imageUrl: 'https://images.unsplash.com/photo-1586363104862-3a5e2ab60d99?auto=format&fit=crop&w=500&q=80',
      color: '58 Dark Green',
      sizeRange: 'S - 3XL',
    ),
    Product(
      id: '464115',
      name: 'กางเกงขาสั้นผ้าคอตตอน ทรงสบาย',
      category: 'MEN',
      price: 590,
      imageUrl: 'https://images.unsplash.com/photo-1591195853828-11db59a44f6b?auto=format&fit=crop&w=500&q=80',
      color: '56 Olive',
      sizeRange: 'S - XL',
    ),
    Product(
      id: '465322',
      name: 'เสื้อแจ็คเก็ตยีนส์ Oversized',
      category: 'UNISEX',
      price: 1990,
      imageUrl: 'https://images.unsplash.com/photo-1576995853123-5a10305d93c0?auto=format&fit=crop&w=500&q=80',
      color: '64 Blue',
      sizeRange: 'XS - XL',
    ),
    Product(
      id: '460912',
      name: 'ชุดเดรสผ้าคอตตอน แขนกุด ทรงเอ',
      category: 'WOMEN',
      price: 1290,
      imageUrl: 'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=500&q=80',
      color: '18 Wine',
      sizeRange: 'S - L',
      isNew: true,
    ),
    Product(
      id: '462119',
      name: 'เสื้อเบลเซอร์ Comfort Jacket',
      category: 'MEN',
      price: 2490,
      imageUrl: 'https://images.unsplash.com/photo-1507679799987-c73779587ccf?auto=format&fit=crop&w=500&q=80',
      color: '69 Navy',
      sizeRange: 'S - XL',
    ),
    Product(
      id: '463770',
      name: 'หมวกแก๊ปกันยูวี (UV Protection Cap)',
      category: 'UNISEX',
      price: 590,
      imageUrl: 'https://images.unsplash.com/photo-1588850561407-ed78c282e89b?auto=format&fit=crop&w=500&q=80',
      color: '09 Black',
      sizeRange: 'ONE SIZE',
    ),
    Product(
      id: '461550',
      name: 'กางเกงยีนส์ทรงกระบอก Wide Straight',
      category: 'WOMEN',
      price: 1490,
      imageUrl: 'https://images.unsplash.com/photo-1541099649105-f69ad21f3246?auto=format&fit=crop&w=500&q=80',
      color: '63 Blue',
      sizeRange: '22 - 30',
    ),
    Product(
      id: '466899',
      name: 'เสื้อโค้ทเทรนช์ กันละอองน้ำ',
      category: 'WOMEN',
      price: 3990,
      imageUrl: 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?auto=format&fit=crop&w=500&q=80',
      color: '32 Beige',
      sizeRange: 'S - XL',
      isNew: true,
    ),
  ];

  int _cartCount = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            // โลโก้กล่องแดงสไตล์ Uniqlo
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              color: const Color(0xFFFF0000),
              child: const Text(
                'UNI\nQLO',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 10,
                  height: 0.95,
                  letterSpacing: 0.8,
                ),
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'รายการสินค้าทั้งหมด',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ],
        ),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('มีสินค้าในตะกร้า $_cartCount ชิ้น'),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
              ),
              if (_cartCount > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Color(0xFFFF0000),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '$_cartCount',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(36),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              border: Border(
                top: BorderSide(color: Colors.grey.shade300, width: 0.5),
                bottom: BorderSide(color: Colors.grey.shade300, width: 0.5),
              ),
            ),
            child: Text(
              'แสดงทั้งหมด ${_products.length} รายการ',
              style: TextStyle(
                color: Colors.grey.shade700,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
      body: ListView.separated(
        itemCount: _products.length,
        separatorBuilder: (context, index) => Divider(
          height: 1,
          color: Colors.grey.shade200,
        ),
        itemBuilder: (context, index) {
          final product = _products[index];
          return _buildProductListItem(product);
        },
      ),
    );
  }

  Widget _buildProductListItem(Product product) {
    return InkWell(
      onTap: () {
        // แสดงรายละเอียดเบื้องต้นเมื่อกดที่รายการ
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('เลือกดู: ${product.name} (รหัส ${product.id})'),
            duration: const Duration(seconds: 1),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // รูปภาพสินค้า
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: Image.network(
                    product.imageUrl,
                    width: 105,
                    height: 125,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        width: 105,
                        height: 125,
                        color: Colors.grey.shade200,
                        child: const Center(
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 105,
                        height: 125,
                        color: Colors.grey.shade200,
                        child: const Icon(
                          Icons.image_not_supported_outlined,
                          color: Colors.grey,
                        ),
                      );
                    },
                  ),
                ),
                if (product.isNew)
                  Positioned(
                    top: 6,
                    left: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      color: Colors.black87,
                      child: const Text(
                        'NEW',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 14),
            // รายละเอียดสินค้า
            Expanded(
              child: SizedBox(
                height: 125,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${product.category}  |  ${product.sizeRange}',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        // ปุ่มหัวใจ (ถูกใจ)
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              product.isFavorite = !product.isFavorite;
                            });
                          },
                          child: Icon(
                            product.isFavorite
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: product.isFavorite
                                ? const Color(0xFFFF0000)
                                : Colors.grey,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      product.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'สี: ${product.color}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'THB ${product.price.toStringAsFixed(0)}',
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFFF0000),
                          ),
                        ),
                        SizedBox(
                          height: 32,
                          child: OutlinedButton(
                            onPressed: () {
                              setState(() {
                                _cartCount++;
                              });
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'เพิ่ม "${product.name}" ลงตะกร้าแล้ว',
                                  ),
                                  duration: const Duration(milliseconds: 900),
                                ),
                              );
                            },
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.black,
                              side: const BorderSide(color: Colors.black87),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                            child: const Text(
                              '+ เพิ่มลงตะกร้า',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}