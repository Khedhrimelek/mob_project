import 'package:flutter/material.dart';
import 'package:tuniauto/pages/vendre.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;
  final Map<String, int> _carCurrentPages = {};
  
  final List<Car> _cars = [
    Car(
      id: '1',
      brand: 'Peugeot',
      model: '208',
      year: 2022,
      price: 55000,
      mileage: 15000,
      fuelType: 'Essence',
      transmission: 'Manuelle',
      images: ['assets/images/208.jpg',
      ],
      description: 'Peugeot 208 comme neuve, entretien chez concessionnaire, pas de accidents.',
      location: 'Tunis',
      seller: 'Auto Premium',
      phone: '+216 56 345 678',
      features: ['Climatisation', 'GPS', 'Caméra de recul', 'Bluetooth', 'Siège chauffant'],
    ),
    Car(
      id: '2',
      brand: 'Renault',
      model: 'Clio 5',
      year: 2021,
      price: 38000,
      mileage: 25000,
      fuelType: 'Diesel',
      transmission: 'Automatique',
      images: ['assets/images/c5.jpg'],
      description: 'Renault Clio 5 full options, très bon état, première main.',
      location: 'Sfax',
      seller: 'Mohamed Ali',
      phone: '+216 98 765 432',
      features: ['Climatisation auto', 'Écran tactile', 'Régulateur de vitesse', 'Toit ouvrant'],
    ),
    Car(
      id: '3',
      brand: 'Volkswagen',
      model: 'Golf 8',
      year: 2023,
      price: 135000,
      mileage: 5000,
      fuelType: 'Essence',
      transmission: 'Automatique',
      images: ['assets/images/g81.jpg',
      'assets/images/g82.jpg',
      'assets/images/g83.jpg',
      'assets/images/g84.jpg',
      'assets/images/g85.jpg',
      'assets/images/g86.jpg',
      ],
      description: 'Golf 8 toute option, garantie constructeur, livraison immédiate.',
      location: 'Sousse',
      seller: 'sehel Auto',
      phone: '+216 55 444 333',
      features: ['LED Matrix', 'Assistance conduite', 'Apple CarPlay', 'Siège massant'],
    ),
    Car(
      id: '4',
      brand: 'Hyundai',
      model: 'Tucson',
      year: 2022,
      price: 120000,
      mileage: 18000,
      fuelType: 'Diesel',
      transmission: 'Automatique',
      images: ['assets/images/tuc.jpg',
      'assets/images/tuc1.jpg',
      'assets/images/tuc2.jpg',
      'assets/images/tuc5.jpg',
      'assets/images/tuc3.jpg',
      'assets/images/tuc4.jpg',
      'assets/images/tuc6.jpg',
      'assets/images/tuc8.jpg',
      'assets/images/tuc7.jpg',
      ],
      description: 'SUV familial spacieux, idéal pour longs trajets, entretien rigoureux.',
      location: 'Tunis',
      seller: 'Hyundai Center',
      phone: '+216 70 123 456',
      features: ['4x4', 'Toit panoramique', 'Système audio premium', 'Capteurs de stationnement'],
    ),
    Car(
      id: '5',
      brand: 'Volkswagen',
      model: 'Golf 6R',
      year: 2012,
      price: 32000,
      mileage: 185000,
      fuelType: 'Diesel',
      transmission: 'Manuelle ',
      images: ['assets/images/g6.jpg',
      'assets/images/g61.jpg',
      'assets/images/g62.jpg',
      'assets/images/g63.jpg',
      'assets/images/g64.jpg',
      'assets/images/g65.jpg',
      'assets/images/g66.jpg',
      'assets/images/g67.jpg',
      'assets/images/g68.jpg',
      ],
      description: ' familial spacieux, idéal pour longs trajets, entretien rigoureux.',
      location: 'Sidi Bouzid',
      seller: 'TRANSKAUTO',
      phone: '+216 74 123 456',
      features: ['mode anti-CO2 ', 'Toit panoramique', 'Système audio premium', 'Capteurs de stationnement'],
    ),
     Car(
      id: '6',
      brand: 'BMW',
      model: 'series 4',
      year: 2015,
      price: 52000,
      mileage: 150000,
      fuelType: 'Diesel',
      transmission: 'automatique ',
      images: [
      'assets/images/bmw1.jpg',
      'assets/images/bmw2.jpg',
      'assets/images/bmw4.jpg',
      'assets/images/bmw5.jpg',
      'assets/images/bmw6.jpg',
      'assets/images/bmw7.jpg',
      ],
      description: ' familial spacieux, idéal pour longs trajets, entretien rigoureux.',
      location: ' nabeul',
      seller: 'SYPHAX AUTO',
      phone: '+216 26 758 456',
      features: ['LED emplimatique ', 'Toit panoramique', 'Système audio premium', 'Capteurs de stationnement'],
    ),
      Car(
        id: '7',
        brand: 'Audi',
        model: 'A4',
        year: 2018,
        price: 70000,
        mileage: 90000,
        fuelType: 'Essence',
        transmission: 'automatique ',
        images: ['assets/images/5.jpg',
        'assets/images/1.jpg',
        'assets/images/2.jpg',
        'assets/images/7.jpg',
        'assets/images/4.jpg',
        ' assets/images/9.jpg',
        'assets/images/6.jpg',
        'assets/images/3.jpg',
        'assets/images/8.jpg', 
        ],
        description: ' familial spacieux, idéal pour longs trajets, entretien rigoureux.',
        location: ' sfax',
        seller: 'Expert AUTO',
        phone: '+216 79 123 456',
        features: ['LED emplimatique ', 'Toit panoramique', 'Système audio premium', 'Capteurs de stationnement'],
      ), 
  ];  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text(
          'TuniAuto',
          style: TextStyle(
            color: Colors.blue[700],
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: Colors.blue[700]),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.filter_list, color: Colors.blue[700]),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: ListView.builder(
              itemCount: _cars.length,
              itemBuilder: (context, index) {
                return _buildCarCard(_cars[index]);
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          if (index == 1) {
            // Page Favoris
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => FavoritesPage(cars: _cars),
              ),
            );
          } else if (index == 2) {
            // Page Vendre
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const SellPage(),
              ),
            );
          } else if (index == 3) {
            // Page Profil
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ProfilePage(),
              ),
            );
          } else {
            setState(() => _currentIndex = index);
          }
        },
        selectedItemColor: Colors.blue[700],
        unselectedItemColor: Colors.grey[600],
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favoris',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle),
            label: 'Vendre',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${_cars.length} véhicules disponibles',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
              Text(
                'Trouvez votre voiture idéale',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(Icons.trending_up, size: 16, color: Colors.blue[700]),
                const SizedBox(width: 4),
                Text(
                  'Tunis',
                  style: TextStyle(
                    color: Colors.blue[700],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCarCard(Car car) {
    final currentPage = _carCurrentPages[car.id] ?? 0;

    return Card(
      margin: const EdgeInsets.all(8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 200,
            child: Stack(
              children: [
                PageView.builder(
                  itemCount: car.images.length,
                  onPageChanged: (index) {
                    setState(() {
                      _carCurrentPages[car.id] = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(12),
                          topRight: Radius.circular(12),
                        ),
                        image: DecorationImage(
                          image: AssetImage(car.images[index]),
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  },
                ),
                
                if (car.images.length > 1)
                  Positioned(
                    bottom: 8,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        car.images.length,
                        (index) => Container(
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: currentPage == index 
                                ? Colors.white 
                                : Colors.white.withOpacity(0.5),
                          ),
                        ),
                      ),
                    ),
                  ),
                
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '${car.year}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
                
                Positioned(
                  top: 8,
                  left: 8,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        car.isFavorite = !car.isFavorite;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        car.isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: car.isFavorite ? Colors.red : Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ),
                
                if (car.images.length > 1)
                  Positioned(
                    top: 40,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '${currentPage + 1}/${car.images.length}',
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
          ),
          
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${car.brand} ${car.model}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${car.price} DT',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue[700],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                
                Row(
                  children: [
                    _buildFeatureIcon(Icons.speed, '${car.mileage} km'),
                    const SizedBox(width: 16),
                    _buildFeatureIcon(Icons.local_gas_station, car.fuelType),
                    const SizedBox(width: 16),
                    _buildFeatureIcon(Icons.settings, car.transmission),
                  ],
                ),
                const SizedBox(height: 12),
                
                Text(
                  car.description,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 12),
                
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: car.features.take(3).map((feature) => 
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.blue[50],
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        feature,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.blue[700],
                        ),
                      ),
                    ),
                  ).toList(),
                ),
                const SizedBox(height: 12),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
                        const SizedBox(width: 4),
                        Text(
                          car.location,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(Icons.person, size: 16, color: Colors.grey[600]),
                        const SizedBox(width: 4),
                        Text(
                          car.seller,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _showCarDetails(car),
                        icon: const Icon(Icons.remove_red_eye, size: 16),
                        label: const Text('Voir détails'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.blue[700],
                          side: BorderSide(color: Colors.blue[700]!),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => _contactSeller(car),
                        icon: const Icon(Icons.phone, size: 16),
                        label: const Text('Appeler'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue[700],
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureIcon(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey[600]),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  void _showCarDetails(Car car) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => _buildCarDetailsSheet(car),
    );
  }

  void _contactSeller(Car car) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Contacter ${car.seller}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Téléphone: ${car.phone}'),
            const SizedBox(height: 8),
            Text('Localisation: ${car.location}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Appeler'),
          ),
        ],
      ),
    );
  }

  Widget _buildCarDetailsSheet(Car car) {
    final currentPage = _carCurrentPages[car.id] ?? 0;

    return Container(
      padding: const EdgeInsets.all(16),
      height: MediaQuery.of(context).size.height * 0.9,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${car.brand} ${car.model}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          Expanded(
            flex: 2,
            child: Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    itemCount: car.images.length,
                    onPageChanged: (index) {
                      setState(() {
                        _carCurrentPages[car.id] = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(12),
                          image: DecorationImage(
                            image: AssetImage(car.images[index]),
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    car.images.length,
                    (index) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: index == currentPage
                            ? Colors.blue[700]!
                            : Colors.blue[700]!.withOpacity(0.3),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          
          Expanded(
            flex: 3,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      '${car.price} DT',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue[700],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  const Text(
                    'Caractéristiques principales',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    childAspectRatio: 4,
                    children: [
                      _buildDetailItem('Année', '${car.year}'),
                      _buildDetailItem('Kilométrage', '${car.mileage} km'),
                      _buildDetailItem('Carburant', car.fuelType),
                      _buildDetailItem('Transmission', car.transmission),
                    ],
                  ),
                  const SizedBox(height: 16),
                  
                  const Text(
                    'Équipements',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: car.features.map((feature) => 
                      Chip(
                        label: Text(feature),
                        backgroundColor: Colors.blue[50],
                      ),
                    ).toList(),
                  ),
                  const SizedBox(height: 16),
                  
                  const Text(
                    'Description',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(car.description),
                  const SizedBox(height: 16),
                  
                  const Text(
                    'Informations vendeur',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ListTile(
                    leading: const Icon(Icons.person),
                    title: Text(car.seller),
                    subtitle: Text(car.location),
                    trailing: IconButton(
                      icon: const Icon(Icons.phone),
                      onPressed: () => _contactSeller(car),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem(String title, String value) {
    return Row(
      children: [
        Text(
          '$title: ',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        Text(value),
      ],
    );
  }
}

class Car {
  final String id;
  final String brand;
  final String model;
  final int year;
  final int price;
  final int mileage;
  final String fuelType;
  final String transmission;
  final List<String> images;
  final String description;
  final String location;
  final String seller;
  final String phone;
  final List<String> features;
  bool isFavorite;

  Car({
    required this.id,
    required this.brand,
    required this.model,
    required this.year,
    required this.price,
    required this.mileage,
    required this.fuelType,
    required this.transmission,
    required this.images,
    required this.description,
    required this.location,
    required this.seller,
    required this.phone,
    required this.features,
    this.isFavorite = false,
  });
}

class FavoritesPage extends StatefulWidget {
  final List<Car> cars;

  const FavoritesPage({super.key, required this.cars});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  final Map<String, int> _carCurrentPages = {};

  @override
  Widget build(BuildContext context) {
    final favoriteCars = widget.cars.where((car) => car.isFavorite).toList();

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text(
          'Mes Favoris',
          style: TextStyle(
            color: Colors.blue[700],
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.blue[700]),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: favoriteCars.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 64,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Aucun favori',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Ajoutez des voitures à vos favoris',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: favoriteCars.length,
              itemBuilder: (context, index) {
                return _buildFavoriteCarCard(favoriteCars[index]);
              },
            ),
    );
  }

  Widget _buildFavoriteCarCard(Car car) {
    final currentPage = _carCurrentPages[car.id] ?? 0;

    return Card(
      margin: const EdgeInsets.all(8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 150,
            child: Stack(
              children: [
                PageView.builder(
                  itemCount: car.images.length,
                  onPageChanged: (index) {
                    setState(() {
                      _carCurrentPages[car.id] = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(12),
                          topRight: Radius.circular(12),
                        ),
                        image: DecorationImage(
                          image: AssetImage(car.images[index]),
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  },
                ),
                
                if (car.images.length > 1)
                  Positioned(
                    bottom: 8,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        car.images.length,
                        (index) => Container(
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: currentPage == index 
                                ? Colors.white 
                                : Colors.white.withOpacity(0.5),
                          ),
                        ),
                      ),
                    ),
                  ),
                
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '${car.year}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
                
                Positioned(
                  top: 8,
                  left: 8,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        car.isFavorite = false;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.favorite,
                        color: Colors.red,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${car.brand} ${car.model}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${car.price} DT',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue[700],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.speed, size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text('${car.mileage} km', style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                    const SizedBox(width: 16),
                    Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(car.location, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => _showCarDetails(car, context),
                        child: const Text('Voir détails'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => _contactSeller(car, context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue[700],
                        ),
                        child: const Text('Appeler'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showCarDetails(Car car, BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => _buildCarDetailsSheet(car),
    );
  }

  void _contactSeller(Car car, BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Contacter ${car.seller}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Téléphone: ${car.phone}'),
            const SizedBox(height: 8),
            Text('Localisation: ${car.location}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Appeler'),
          ),
        ],
      ),
    );
  }

  Widget _buildCarDetailsSheet(Car car) {
    final currentPage = _carCurrentPages[car.id] ?? 0;

    return Container(
      padding: const EdgeInsets.all(16),
      height: MediaQuery.of(context).size.height * 0.9,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${car.brand} ${car.model}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          Expanded(
            flex: 2,
            child: Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    itemCount: car.images.length,
                    onPageChanged: (index) {
                      setState(() {
                        _carCurrentPages[car.id] = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(12),
                          image: DecorationImage(
                            image: AssetImage(car.images[index]),
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    car.images.length,
                    (index) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: index == currentPage
                            ? Colors.blue[700]!
                            : Colors.blue[700]!.withOpacity(0.3),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          
          Expanded(
            flex: 3,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      '${car.price} DT',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue[700],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  const Text(
                    'Caractéristiques principales',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    childAspectRatio: 4,
                    children: [
                      _buildDetailItem('Année', '${car.year}'),
                      _buildDetailItem('Kilométrage', '${car.mileage} km'),
                      _buildDetailItem('Carburant', car.fuelType),
                      _buildDetailItem('Transmission', car.transmission),
                    ],
                  ),
                  const SizedBox(height: 16),
                  
                  const Text(
                    'Équipements',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: car.features.map((feature) => 
                      Chip(
                        label: Text(feature),
                        backgroundColor: Colors.blue[50],
                      ),
                    ).toList(),
                  ),
                  const SizedBox(height: 16),
                  
                  const Text(
                    'Description',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(car.description),
                  const SizedBox(height: 16),
                  
                  const Text(
                    'Informations vendeur',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ListTile(
                    leading: const Icon(Icons.person),
                    title: Text(car.seller),
                    subtitle: Text(car.location),
                    trailing: IconButton(
                      icon: const Icon(Icons.phone),
                      onPressed: () => _contactSeller(car, context),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem(String title, String value) {
    return Row(
      children: [
        Text(
          '$title: ',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        Text(value),
      ],
    );
  }
}

// PAGE PROFIL
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Mon Profil',
          style: TextStyle(
            color: Colors.blue[700],
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.blue[700]),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Text(
          'Page Profil en construction',
          style: TextStyle(
            fontSize: 18,
            color: Colors.grey[600],
          ),
        ),
      ),
    );
  }
}