import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../models/cart.dart'; // CartProvider için

class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  // Seçilen özelleştirme seçeneklerini tutmak için değişkenler
  String? _selectedMilkOption; // Kahveler için süt seçeneği
  String? _selectedSugarLevel; // Kahveler için şeker seviyesi
  TextEditingController _notesController = TextEditingController(); // Ek notlar

  @override
  void initState() {
    super.initState();
    // Varsayılan seçenekleri belirleyebiliriz
    if (widget.product.category == 'Sıcak Kahveler' || widget.product.category == 'Soğuk Kahveler') {
      _selectedMilkOption = 'Normal Süt';
      _selectedSugarLevel = 'Normal';
    }
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product.name),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Ürün Resmi
            Hero( // Animasyonlu geçiş için Hero widget'ı kullanıyoruz
              tag: widget.product.id, // Benzersiz bir tag olmalı
              child: Image.network(
                widget.product.imageUrl,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    Container(
                      height: 250,
                      color: Colors.grey[300],
                      child: const Center(child: Icon(Icons.broken_image, size: 80, color: Colors.grey)),
                    ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    widget.product.name,
                    style: TextStyle(
                      fontSize: 28.0,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    widget.product.description,
                    style: TextStyle(
                      fontSize: 16.0,
                      color: Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  Text(
                    'Fiyat: ${widget.product.price.toStringAsFixed(2)} TL',
                    style: TextStyle(
                      fontSize: 22.0,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                  ),
                  const SizedBox(height: 24.0),

                  // --- Özelleştirme Seçenekleri (Kategoriye Göre) ---
                  if (widget.product.category == 'Sıcak Kahveler' || widget.product.category == 'Soğuk Kahveler')
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Süt Seçeneği:',
                          style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor),
                        ),
                        Row(
                          children: [
                            ChoiceChip(
                              label: const Text('Normal Süt'),
                              selected: _selectedMilkOption == 'Normal Süt',
                              onSelected: (selected) {
                                setState(() => _selectedMilkOption = 'Normal Süt');
                              },
                              selectedColor: Theme.of(context).primaryColor,
                              labelStyle: TextStyle(color: _selectedMilkOption == 'Normal Süt' ? Theme.of(context).colorScheme.onPrimary : Theme.of(context).primaryColor),
                            ),
                            const SizedBox(width: 8),
                            ChoiceChip(
                              label: const Text('Laktozsuz Süt'),
                              selected: _selectedMilkOption == 'Laktozsuz Süt',
                              onSelected: (selected) {
                                setState(() => _selectedMilkOption = 'Laktozsuz Süt');
                              },
                              selectedColor: Theme.of(context).primaryColor,
                              labelStyle: TextStyle(color: _selectedMilkOption == 'Laktozsuz Süt' ? Theme.of(context).colorScheme.onPrimary : Theme.of(context).primaryColor),
                            ),
                            const SizedBox(width: 8),
                            ChoiceChip(
                              label: const Text('Badem Sütü'),
                              selected: _selectedMilkOption == 'Badem Sütü',
                              onSelected: (selected) {
                                setState(() => _selectedMilkOption = 'Badem Sütü');
                              },
                              selectedColor: Theme.of(context).primaryColor,
                              labelStyle: TextStyle(color: _selectedMilkOption == 'Badem Sütü' ? Theme.of(context).colorScheme.onPrimary : Theme.of(context).primaryColor),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16.0),
                        Text(
                          'Şeker Seviyesi:',
                          style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor),
                        ),
                        Row(
                          children: [
                            ChoiceChip(
                              label: const Text('Az Şekerli'),
                              selected: _selectedSugarLevel == 'Az Şekerli',
                              onSelected: (selected) {
                                setState(() => _selectedSugarLevel = 'Az Şekerli');
                              },
                              selectedColor: Theme.of(context).primaryColor,
                              labelStyle: TextStyle(color: _selectedSugarLevel == 'Az Şekerli' ? Theme.of(context).colorScheme.onPrimary : Theme.of(context).primaryColor),
                            ),
                            const SizedBox(width: 8),
                            ChoiceChip(
                              label: const Text('Normal'),
                              selected: _selectedSugarLevel == 'Normal',
                              onSelected: (selected) {
                                setState(() => _selectedSugarLevel = 'Normal');
                              },
                              selectedColor: Theme.of(context).primaryColor,
                              labelStyle: TextStyle(color: _selectedSugarLevel == 'Normal' ? Theme.of(context).colorScheme.onPrimary : Theme.of(context).primaryColor),
                            ),
                            const SizedBox(width: 8),
                            ChoiceChip(
                              label: const Text('Çok Şekerli'),
                              selected: _selectedSugarLevel == 'Çok Şekerli',
                              onSelected: (selected) {
                                setState(() => _selectedSugarLevel = 'Çok Şekerli');
                              },
                              selectedColor: Theme.of(context).primaryColor,
                              labelStyle: TextStyle(color: _selectedSugarLevel == 'Çok Şekerli' ? Theme.of(context).colorScheme.onPrimary : Theme.of(context).primaryColor),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16.0),
                      ],
                    ),

                  Text(
                    'Ek Notlar:',
                    style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor),
                  ),
                  const SizedBox(height: 8.0),
                  TextField(
                    controller: _notesController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: 'Özel isteklerinizi belirtin (örn: buzsuz, kremasız)',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: BorderSide(color: Theme.of(context).primaryColor),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 2.0),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24.0),

                  // Sepete Ekle Butonu
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // Ürünü sepete özelleştirilmiş bilgilerle ekle
                        String customizationDetails = '';
                        if (widget.product.category == 'Sıcak Kahveler' || widget.product.category == 'Soğuk Kahveler') {
                          customizationDetails += 'Süt: ${_selectedMilkOption ?? 'Normal Süt'}\n';
                          customizationDetails += 'Şeker: ${_selectedSugarLevel ?? 'Normal'}\n';
                        }
                        if (_notesController.text.isNotEmpty) {
                          customizationDetails += 'Not: ${_notesController.text}\n';
                        }

                        // Eğer CartItem modelini özelleştirme detaylarını alacak şekilde güncellersek daha iyi olur
                        // Şimdilik description'a ekleyebiliriz veya Product modelini genişletebiliriz.
                        // Geçici olarak, description'a ekleyelim ki sepette görülsün.
                        // Daha iyi bir çözüm için CartItem modelini ve addItem metodunu güncelleyeceğiz.
                        Product customizedProduct = Product(
                          id: widget.product.id + DateTime.now().millisecondsSinceEpoch.toString(), // Her özelleştirilmiş ürün için benzersiz ID
                          name: widget.product.name,
                          description: customizationDetails.isNotEmpty
                              ? '${widget.product.description}\n\nÖzelleştirme:\n$customizationDetails'
                              : widget.product.description,
                          price: widget.product.price,
                          imageUrl: widget.product.imageUrl,
                          category: widget.product.category,
                        );

                        cart.addItem(customizedProduct);

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${widget.product.name} sepete eklendi!'),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                        Navigator.of(context).pop(); // Sepete ekledikten sonra geri dön
                      },
                      icon: const Icon(Icons.add_shopping_cart),
                      label: const Text('Sepete Ekle'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        foregroundColor: Theme.of(context).colorScheme.onPrimary,
                        padding: const EdgeInsets.symmetric(vertical: 15.0),
                        textStyle: const TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}