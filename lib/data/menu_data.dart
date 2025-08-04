import '../models/product.dart';

List<Product> dummyProducts = [
  // --- Soğuk Kahveler ---
  Product(
    id: 'sk1',
    name: 'Ice Latte',
    description: 'Espresso, soğuk süt ve buz ile hazırlanan ferahlatıcı latte.',
    price: 155.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2020/07/04/18/19/iced-coffee-5369650_1280.jpg',
    category: 'Soğuk Kahveler',
  ),
  Product(
    id: 'sk2',
    name: 'Ice Americano',
    description: 'Soğuk su ve buz ile inceltilmiş espresso.',
    price: 150.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2017/05/11/19/40/americano-2305886_1280.jpg', // Americano resmi kullanıldı
    category: 'Soğuk Kahveler',
  ),
  Product(
    id: 'sk3',
    name: 'Ice Mocha', // İlk Ice Mocha
    description: 'Espresso, soğuk süt, çikolata sosu ve buz ile hazırlanan lezzet.',
    price: 160.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2017/04/09/09/59/cappuccino-2216172_1280.jpg', // Mocha resmi
    category: 'Soğuk Kahveler',
  ),
  Product(
    id: 'sk4',
    name: 'Frappe',
    description: 'Buzlu, köpüklü ve tatlı bir kahve deneyimi.',
    price: 160.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2018/05/17/15/34/frappe-3408666_1280.jpg',
    category: 'Soğuk Kahveler',
  ),
  Product(
    id: 'sk5',
    name: 'Ice Caramel Macchiato',
    description: 'Buzlu espresso, vanilya şurubu, süt ve karamel sosu.',
    price: 160.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2022/01/17/10/37/coffee-6944629_1280.jpg', // Karamel Macchiato görseli
    category: 'Soğuk Kahveler',
  ),
  Product(
    id: 'sk6',
    name: 'Ice White Chocolate Mocha',
    description: 'Beyaz çikolata, espresso, soğuk süt ve buz.',
    price: 160.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2020/07/04/18/19/iced-coffee-5369650_1280.jpg', // Benzer görsel
    category: 'Soğuk Kahveler',
  ),
  Product(
    id: 'sk7',
    name: 'Ice Hazelnut Latte',
    description: 'Fındık şurubu, espresso, soğuk süt ve buz.',
    price: 155.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2016/11/29/13/21/coffee-1869806_1280.jpg', // Latte resmi
    category: 'Soğuk Kahveler',
  ),
  Product(
    id: 'sk8',
    name: 'Ice Chocolate',
    description: 'Soğuk süt ve çikolata ile hazırlanan serinletici içecek.',
    price: 150.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2016/08/11/00/39/iced-tea-1585257_1280.jpg', // Soğuk içecek görseli
    category: 'Soğuk Kahveler',
  ),
  Product(
    id: 'sk9',
    name: 'Affogato',
    description: 'Bir top vanilyalı dondurma üzerine dökülmüş sıcak espresso.',
    price: 160.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2019/07/08/17/37/affogato-4324838_1280.jpg',
    category: 'Soğuk Kahveler',
  ),

  // --- Sıcak Kahveler ---
  Product(
    id: 'sc1',
    name: 'Filtre Kahve',
    description: 'Günün özenle seçilmiş filtre kahvesi.',
    price: 145.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2017/04/23/16/09/coffee-2253011_1280.jpg',
    category: 'Sıcak Kahveler',
  ),
  Product(
    id: 'sc2',
    name: 'Espresso',
    description: 'Yoğun ve aromatik İtalyan kahvesi.',
    price: 140.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2017/04/09/09/58/espresso-2216170_1280.jpg',
    category: 'Sıcak Kahveler',
  ),
  Product(
    id: 'sc3',
    name: 'Latte', // İlk Latte
    description: 'Sütlü, köpüklü ve yumuşak içimli kahve klasiği.',
    price: 150.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2016/11/29/13/21/coffee-1869806_1280.jpg',
    category: 'Sıcak Kahveler',
  ),
  Product(
    id: 'sc4',
    name: 'Cappuccino',
    description: 'Yoğun espresso, sıcak süt ve kremsi süt köpüğünün eşsiz dengesi.',
    price: 150.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2017/02/09/14/05/cappuccino-2053893_1280.jpg',
    category: 'Sıcak Kahveler',
  ),
  Product(
    id: 'sc5',
    name: 'Mocha',
    description: 'Espresso, sıcak süt ve çikolata sosunun mükemmel uyumu.',
    price: 155.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2017/04/09/09/59/cappuccino-2216172_1280.jpg', // Mocha resmi
    category: 'Sıcak Kahveler',
  ),
  Product(
    id: 'sc6',
    name: 'Caramel Macchiato',
    description: 'Espresso, vanilya şurubu, süt ve karamel sosu.',
    price: 155.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2022/01/17/10/37/coffee-6944629_1280.jpg', // Karamel Macchiato görseli
    category: 'Sıcak Kahveler',
  ),
  Product(
    id: 'sc7',
    name: 'White Chocolate Mocha',
    description: 'Beyaz çikolata, espresso ve sıcak süt.',
    price: 155.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2016/09/20/00/01/coffee-1681944_1280.jpg', // Beyaz çikolatalı kahve görseli
    category: 'Sıcak Kahveler',
  ),
  Product(
    id: 'sc8',
    name: 'Türk Kahvesi',
    description: 'Geleneksel lezzet, bol köpüklü Türk kahvesi.',
    price: 140.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2017/02/27/15/48/turkish-coffee-2104085_1280.jpg',
    category: 'Sıcak Kahveler',
  ),
  Product(
    id: 'sc9',
    name: 'Sıcak Çikolata',
    description: 'Kremalı ve lezzetli sıcak çikolata.',
    price: 150.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2017/01/10/12/57/hot-chocolate-1969695_1280.jpg',
    category: 'Sıcak Kahveler',
  ),

  // --- Tatlılar ---
  Product(
    id: 't1',
    name: 'Cheesecake',
    description: 'Krem peynirli, hafif ve lezzetli bir pasta.',
    price: 160.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2016/08/04/16/08/cheesecake-1569424_1280.jpg',
    category: 'Tatlılar',
  ),
  Product(
    id: 't2',
    name: 'Tiramisu',
    description: 'İtalyan kahve aromalı, mascarpone peynirli katmanlı tatlı.',
    price: 155.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2017/04/04/18/02/tiramisu-2200898_1280.jpg',
    category: 'Tatlılar',
  ),
  Product(
    id: 't3',
    name: 'Brownie',
    description: 'Yoğun çikolatalı, içi nemli Amerikan tatlısı.',
    price: 150.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2017/03/30/15/33/brownie-2189447_1280.jpg',
    category: 'Tatlılar',
  ),
  Product(
    id: 't4',
    name: 'Cookie',
    description: 'Çikolata parçacıklı, çıtır dışı yumuşak içli kurabiye.',
    price: 135.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2017/05/26/16/07/chocolate-chip-cookies-2346917_1280.jpg',
    category: 'Tatlılar',
  ),
  Product(
    id: 't5',
    name: 'Profiterol',
    description: 'Mini eklerler, krema ve çikolata sosuyla.',
    price: 150.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2017/06/16/18/17/profiterole-2411130_1280.jpg',
    category: 'Tatlılar',
  ),
  Product(
    id: 't6',
    name: 'Donut',
    description: 'Çeşitli soslar ve süslemelerle tatlı halka.',
    price: 140.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2017/01/10/19/27/donuts-1969854_1280.jpg',
    category: 'Tatlılar',
  ),
  Product(
    id: 't7',
    name: 'Magnolia',
    description: 'Muz, bisküvi ve özel krema ile hazırlanan hafif tatlı.',
    price: 150.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2021/08/04/04/56/magnolia-6519129_1280.jpg',
    category: 'Tatlılar',
  ),
  Product(
    id: 't8',
    name: 'Waffle',
    description: 'Taze meyveler, çikolata ve dondurma ile servis edilen waffle.',
    price: 165.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2017/01/10/19/08/waffle-1969766_1280.jpg',
    category: 'Tatlılar',
  ),
  Product(
    id: 't9',
    name: 'Cupcake',
    description: 'Mini kek, krema ve süslemelerle.',
    price: 145.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2017/03/30/17/38/cupcake-2188894_1280.jpg',
    category: 'Tatlılar',
  ),
  Product(
    id: 't10',
    name: 'Mozaik Pasta',
    description: 'Bisküvi ve çikolata ile hazırlanan soğuk pasta.',
    price: 150.00,
    imageUrl: 'https://cdn.pixabay.com/photo/2016/03/05/20/00/chocolate-1239841_1280.jpg', // Benzer görsel
    category: 'Tatlılar',
  ),
];