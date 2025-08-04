import 'package:flutter/material.dart';
import '../data/menu_data.dart'; // Dummy ürün verilerinizin olduğu dosya
import '../models/product.dart'; // Product modeliniz
import '../screens/product_detail_screen.dart'; // Yeni oluşturduğunuz ürün detay ekranınız

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  // Bu değişkenlerin burada tanımlandığından emin olun
  List<String> _categories = [];
  String? _selectedCategory;

  @override
  void initState() {
    super.initState();
    // Dummy ürün verilerinden kategorileri al ve benzersiz hale getir
    _categories = dummyProducts.map((product) => product.category).toSet().toList();
    
    // Kategorileri belirli bir sıraya göre manuel olarak sıralayabilirsiniz
    // Örneğin: ['Sıcak Kahveler', 'Soğuk Kahveler', 'Tatlılar', 'Atıştırmalıklar']
    // Eğer dummyProducts'taki kategorileriniz daha fazlaysa, buraya eklemeyi unutmayın.
    // Varsayılan olarak ilk kategoriyi seçili yap
    if (_categories.isNotEmpty) {
      _selectedCategory = _categories[0];
    }
  }

  @override
  Widget build(BuildContext context) {
    // Seçili kategoriye göre ürünleri filtrele
    List<Product> filteredProducts = dummyProducts.where(
      (product) => product.category == _selectedCategory
    ).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _categories.map((category) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: _selectedCategory == category,
                    selectedColor: Theme.of(context).primaryColor,
                    labelStyle: TextStyle(
                      color: _selectedCategory == category 
                          ? Theme.of(context).colorScheme.onPrimary 
                          : Theme.of(context).primaryColor,
                    ),
                    onSelected: (bool selected) {
                      setState(() {
                        if (selected) {
                          _selectedCategory = category;
                        }
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        Expanded(
          child: filteredProducts.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.coffee_outlined, size: 80, color: Theme.of(context).primaryColor.withOpacity(0.5)),
                      const SizedBox(height: 16),
                      Text(
                        'Bu kategoride ürün bulunmamaktadır.',
                        style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  itemCount: filteredProducts.length,
                  itemBuilder: (context, index) {
                    final product = filteredProducts[index];
                    return Card(
                      margin: const EdgeInsets.all(8.0),
                      color: Theme.of(context).cardTheme.color, // Temadan kart rengini al
                      child: InkWell( // Kartı tıklanabilir yapmak için InkWell kullanıyoruz
                        onTap: () {
                          // Ürün kartına tıklandığında ürün detay ekranına geçiş
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (ctx) => ProductDetailScreen(product: product),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Hero( // Animasyon için Hero widget'ı ekliyoruz
                                tag: product.id, // Benzersiz tag
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8.0),
                                  child: Image.network(
                                    product.imageUrl,
                                    width: 80,
                                    height: 80,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) =>
                                        const Icon(Icons.broken_image, size: 80, color: Colors.grey),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12.0),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product.name,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16.0,
                                        color: Theme.of(context).primaryColor,
                                      ),
                                    ),
                                    const SizedBox(height: 4.0),
                                    Text(
                                      product.description,
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 12.0,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 8.0),
                                    Text(
                                      '${product.price.toStringAsFixed(2)} TL',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14.0,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              // "Sepete Ekle" butonu buradan kaldırıldı, artık detay sayfasında
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}