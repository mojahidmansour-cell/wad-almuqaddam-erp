import 'package:flutter/material.dart';

void main() {
  runApp(const WadAlMuqaddamApp());
}

class WadAlMuqaddamApp extends StatelessWidget {
  const WadAlMuqaddamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ود المقدم ERP',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF7A1F2B)),
        useMaterial3: true,
        fontFamily: 'Arial',
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: DashboardPage(),
      ),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      const DashboardItem(
        title: 'المنتجات والمخزون',
        icon: Icons.inventory_2_outlined,
      ),
      const DashboardItem(title: 'العملاء', icon: Icons.people_alt_outlined),
      const DashboardItem(
        title: 'المبيعات',
        icon: Icons.point_of_sale_outlined,
      ),
      const DashboardItem(title: 'تحصيل الديون', icon: Icons.payments_outlined),
      const DashboardItem(
        title: 'المصروفات',
        icon: Icons.receipt_long_outlined,
      ),
      const DashboardItem(
        title: 'التقارير اليومية',
        icon: Icons.bar_chart_outlined,
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F1EE),
      appBar: AppBar(
        backgroundColor: const Color(0xFF7A1F2B),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'ود المقدم ERP',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFF7A1F2B),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                children: [
                  Icon(Icons.storefront, size: 48, color: Colors.white),
                  SizedBox(height: 8),
                  Text(
                    'ود المقدم لتوزيع الدقيق ومستهلكات المخابز',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'لوحة التحكم الرئيسية',
                    style: TextStyle(color: Colors.white70, fontSize: 15),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Expanded(
              child: GridView.builder(
                itemCount: items.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.15,
                ),
                itemBuilder: (context, index) {
                  return DashboardCard(item: items[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DashboardItem {
  final String title;
  final IconData icon;

  const DashboardItem({required this.title, required this.icon});
}

class DashboardCard extends StatelessWidget {
  final DashboardItem item;

  const DashboardCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('تم فتح قسم ${item.title}')));
        },
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(item.icon, size: 42, color: const Color(0xFF7A1F2B)),
              const SizedBox(height: 10),
              Text(
                item.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';

void main() {
  runApp(const WadAlMuqaddamApp());
}

class WadAlMuqaddamApp extends StatelessWidget {
  const WadAlMuqaddamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ود المقدم ERP',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7A1F2B),
        ),
        useMaterial3: true,
        fontFamily: 'Arial',
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: DashboardPage(),
      ),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      const DashboardItem(
        title: 'المنتجات والمخزون',
        icon: Icons.inventory_2_outlined,
      ),
      const DashboardItem(
        title: 'العملاء',
        icon: Icons.people_alt_outlined,
      ),
      const DashboardItem(
        title: 'المبيعات',
        icon: Icons.point_of_sale_outlined,
      ),
      const DashboardItem(
        title: 'تحصيل الديون',
        icon: Icons.payments_outlined,
      ),
      const DashboardItem(
        title: 'المصروفات',
        icon: Icons.receipt_long_outlined,
      ),
      const DashboardItem(
        title: 'التقارير اليومية',
        icon: Icons.bar_chart_outlined,
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F1EE),
      appBar: AppBar(
        backgroundColor: const Color(0xFF7A1F2B),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'ود المقدم ERP',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFF7A1F2B),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.storefront,
                    size: 48,
                    color: Colors.white,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'ود المقدم لتوزيع الدقيق ومستهلكات المخابز',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'لوحة التحكم الرئيسية',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Expanded(
              child: GridView.builder(
                itemCount: items.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.15,
                ),
                itemBuilder: (context, index) {
                  return DashboardCard(item: items[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DashboardItem {
  final String title;
  final IconData icon;

  const DashboardItem({
    required this.title,
    required this.icon,
  });
}

class DashboardCard extends StatelessWidget {
  final DashboardItem item;

  const DashboardCard({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          onTap: () {
  if (item.title == 'المنتجات والمخزون') {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ProductsPage(),
      ),
    );
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('سيتم تجهيز قسم ${item.title} قريبًا'),
      ),
    );
  }
},
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                item.icon,
                size: 42,
                color: const Color(0xFF7A1F2B),
              ),
              const SizedBox(height: 10),
              Text(
                item.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }class DashboardCard extends StatelessWidget {
  final DashboardItem item;

  const DashboardCard({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          if (item.title == 'المنتجات والمخزون') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const ProductsPage(),
              ),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'سيتم تجهيز قسم ${item.title} قريبًا',
                ),
              ),
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                item.icon,
                size: 42,
                color: const Color(0xFF7A1F2B),
              ),
              const SizedBox(height: 10),
              Text(
                item.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  final List<Product> products = [
    Product(
      name: 'دقيق روتانا 25 كجم',
      category: 'دقيق',
      quantity: 80,
      purchasePrice: 66000,
      salePrice: 69500,
    ),
    Product(
      name: 'دقيق أصفر فاخر 10 كجم',
      category: 'دقيق',
      quantity: 35,
      purchasePrice: 27500,
      salePrice: 29800,
    ),
    Product(
      name: 'خميرة فورية',
      category: 'مستهلكات مخابز',
      quantity: 20,
      purchasePrice: 7500,
      salePrice: 8500,
    ),
  ];

  String searchText = '';

  @override
  Widget build(BuildContext context) {
    final filteredProducts = products.where((product) {
      return product.name.contains(searchText) ||
          product.category.contains(searchText);
    }).toList();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F1EE),
        appBar: AppBar(
          backgroundColor: const Color(0xFF7A1F2B),
          foregroundColor: Colors.white,
          title: const Text(
            'المنتجات والمخزون',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        floatingActionButton: FloatingActionButton.extended(
          backgroundColor: const Color(0xFF7A1F2B),
          foregroundColor: Colors.white,
          onPressed: () {
            _showProductDialog();
          },
          icon: const Icon(Icons.add),
          label: const Text('إضافة منتج'),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(14),
              child: TextField(
                onChanged: (value) {
                  setState(() {
                    searchText = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'البحث عن منتج',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Row(
                children: [
                  Expanded(
                    child: _summaryCard(
                      title: 'عدد المنتجات',
                      value: products.length.toString(),
                      icon: Icons.inventory_2_outlined,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _summaryCard(
                      title: 'إجمالي الكمية',
                      value: products
                          .fold<int>(
                            0,
                            (sum, product) => sum + product.quantity,
                          )
                          .toString(),
                      icon: Icons.stacked_bar_chart,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: filteredProducts.isEmpty
                  ? const Center(
                      child: Text(
                        'لا توجد منتجات',
                        style: TextStyle(fontSize: 18),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(14, 4, 14, 90),
                      itemCount: filteredProducts.length,
                      itemBuilder: (context, index) {
                        final product = filteredProducts[index];

                        return Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(14),
                            leading: CircleAvatar(
                              backgroundColor: const Color(0xFF7A1F2B),
                              foregroundColor: Colors.white,
                              child: const Icon(Icons.inventory_2_outlined),
                            ),
                            title: Text(
                              product.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Text(
                                '${product.category}\n'
                                'الكمية: ${product.quantity}\n'
                                'سعر البيع: ${product.salePrice.toStringAsFixed(0)} ج.س',
                              ),
                            ),
                            isThreeLine: true,
                            trailing: PopupMenuButton<String>(
                              onSelected: (value) {
                                if (value == 'edit') {
                                  _showProductDialog(product: product);
                                } else if (value == 'delete') {
                                  setState(() {
                                    products.remove(product);
                                  });
                                }
                              },
                              itemBuilder: (_) => const [
                                PopupMenuItem(
                                  value: 'edit',
                                  child: Text('تعديل'),
                                ),
                                PopupMenuItem(
                                  value: 'delete',
                                  child: Text('حذف'),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryCard({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Icon(
              icon,
              color: const Color(0xFF7A1F2B),
              size: 30,
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(title),
          ],
        ),
      ),
    );
  }

  void _showProductDialog({Product? product}) {
    final nameController = TextEditingController(
      text: product?.name ?? '',
    );
    final categoryController = TextEditingController(
      text: product?.category ?? '',
    );
    final quantityController = TextEditingController(
      text: product?.quantity.toString() ?? '',
    );
    final purchasePriceController = TextEditingController(
      text: product?.purchasePrice.toStringAsFixed(0) ?? '',
    );
    final salePriceController = TextEditingController(
      text: product?.salePrice.toStringAsFixed(0) ?? '',
    );

    showDialog(
      context: context,
      builder: (dialogContext) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: Text(
              product == null ? 'إضافة منتج جديد' : 'تعديل المنتج',
            ),
            content: SizedBox(
              width: 400,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _dialogField(
                      controller: nameController,
                      label: 'اسم المنتج',
                    ),
                    _dialogField(
                      controller: categoryController,
                      label: 'التصنيف',
                    ),
                    _dialogField(
                      controller: quantityController,
                      label: 'الكمية',
                      number: true,
                    ),
                    _dialogField(
                      controller: purchasePriceController,
                      label: 'سعر الشراء',
                      number: true,
                    ),
                    _dialogField(
                      controller: salePriceController,
                      label: 'سعر البيع',
                      number: true,
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                },
                child: const Text('إلغاء'),
              ),
              ElevatedButton(
                onPressed: () {
                  final name = nameController.text.trim();
                  final category = categoryController.text.trim();
                  final quantity =
                      int.tryParse(quantityController.text.trim()) ?? 0;
                  final purchasePrice =
                      double.tryParse(
                        purchasePriceController.text.trim(),
                      ) ??
                      0;
                  final salePrice =
                      double.tryParse(
                        salePriceController.text.trim(),
                      ) ??
                      0;

                  if (name.isEmpty) {
                    return;
                  }

                  setState(() {
                    if (product == null) {
                      products.add(
                        Product(
                          name: name,
                          category: category,
                          quantity: quantity,
                          purchasePrice: purchasePrice,
                          salePrice: salePrice,
                        ),
                      );
                    } else {
                      product.name = name;
                      product.category = category;
                      product.quantity = quantity;
                      product.purchasePrice = purchasePrice;
                      product.salePrice = salePrice;
                    }
                  });

                  Navigator.pop(dialogContext);
                },
                child: const Text('حفظ'),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _dialogField({
    required TextEditingController controller,
    required String label,
    bool number = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextField(
        controller: controller,
        keyboardType:
            number ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}

class Product {
  String name;
  String category;
  int quantity;
  double purchasePrice;
  double salePrice;

  Product({
    required this.name,
    required this.category,
    required this.quantity,
    required this.purchasePrice,
    required this.salePrice,
  });
}