class Restaurant {
  final String id;
  final String name;
  final String imageUrl;
  final String location;
  final String address;
  final double rating;
  final int reviewCount;
  final int deliveryPrice;
  final String category;
  final bool isOpen;

  const Restaurant({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.location,
    required this.address,
    required this.rating,
    required this.reviewCount,
    required this.deliveryPrice,
    required this.category,
    required this.isOpen,
  });
}

// Données de démonstration
final List<Restaurant> demoRestaurants = [
  Restaurant(
    id: '1',
    name: 'Big up Food',
    imageUrl: 'assets/restaurants/bigup.jpeg',
    location: 'Nlongkak',
    address: "Vallée Nlongkak à 50m de l'école Les Fleurettes",
    rating: 3,
    reviewCount: 1,
    deliveryPrice: 1000,
    category: 'Restaurant',
    isOpen: true,
  ),
  Restaurant(
    id: '2',
    name: 'Pimenterie T&B',
    imageUrl: 'assets/restaurants/pimenterie.png',
    location: 'Nlongkak',
    address: 'face entrée EPC de Djongolo ou à côté de Express Union Etoameki',
    rating: 2,
    reviewCount: 3,
    deliveryPrice: 800,
    category: 'Restaurant',
    isOpen: true,
  ),
];
