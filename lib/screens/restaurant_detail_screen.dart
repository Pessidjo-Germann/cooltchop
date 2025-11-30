import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../models/restaurant.dart';

class RestaurantDetailScreen extends StatefulWidget {
  final Restaurant restaurant;

  const RestaurantDetailScreen({
    super.key,
    required this.restaurant,
  });

  @override
  State<RestaurantDetailScreen> createState() => _RestaurantDetailScreenState();
}

class _RestaurantDetailScreenState extends State<RestaurantDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedMenuCategory = 0;

  final List<Map<String, dynamic>> _menuCategories = [
    {'icon': Icons.restaurant, 'label': 'Plats\nprincipaux'},
    {'icon': Icons.local_bar, 'label': 'Boissons'},
    {'icon': Icons.soup_kitchen, 'label': 'Plats du Jour'},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this, initialIndex: 1);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Détails restaurant',
          style: TextStyle(
            color: AppColors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image du restaurant
            Container(
              height: 200,
              width: double.infinity,
              color: Colors.grey.shade300,
              child: Image.asset(
                widget.restaurant.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.green.shade400,
                          Colors.yellow.shade400,
                          Colors.red.shade400,
                        ],
                      ),
                    ),
                    child: Center(
                      child: Text(
                        widget.restaurant.name[0],
                        style: const TextStyle(
                          fontSize: 60,
                          fontWeight: FontWeight.bold,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            // Infos du restaurant
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nom
                  Text(
                    widget.restaurant.name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Statut ouvert/fermé
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        color: AppColors.primaryRed,
                        size: 18,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        widget.restaurant.isOpen ? 'uvert' : 'Fermé',
                        style: TextStyle(
                          color: widget.restaurant.isOpen
                              ? AppColors.primaryRed
                              : Colors.grey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        ' - Ferme à 21h00',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  // Adresse
                  Text(
                    '${widget.restaurant.location} : Yaoundé, Cameroun',
                    style: TextStyle(
                      color: Colors.grey.shade700,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Étoiles
                  Row(
                    children: List.generate(5, (index) {
                      return Icon(
                        index < widget.restaurant.rating
                            ? Icons.star
                            : Icons.star_border,
                        color: AppColors.primaryRed,
                        size: 28,
                      );
                    }),
                  ),
                  const SizedBox(height: 12),
                  // Tag Restaurant
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryRed,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      widget.restaurant.category,
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Visiteurs et Partager
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '24 visiteurs ce mois',
                        style: TextStyle(
                          color: Colors.grey.shade700,
                          fontSize: 14,
                        ),
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.share,
                            color: Colors.grey.shade600,
                            size: 20,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Partager',
                            style: TextStyle(
                              color: Colors.grey.shade700,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Divider
            Divider(color: Colors.grey.shade200, height: 1),
            // TabBar
            Container(
              color: AppColors.white,
              child: TabBar(
                controller: _tabController,
                labelColor: AppColors.black,
                unselectedLabelColor: AppColors.grey,
                indicatorColor: AppColors.primaryRed,
                indicatorWeight: 3,
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
                tabs: const [
                  Tab(text: "Vue d'ensen"),
                  Tab(text: 'Menu'),
                  Tab(text: 'Avis'),
                ],
              ),
            ),
            // Contenu des tabs
            SizedBox(
              height: 300,
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildVueEnsembleTab(),
                  _buildMenuTab(),
                  _buildAvisTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVueEnsembleTab() {
    return const Center(
      child: Text(
        "Vue d'ensemble du restaurant",
        style: TextStyle(color: AppColors.grey),
      ),
    );
  }

  Widget _buildMenuTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            'Carte de menu du restaurant',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.black,
            ),
          ),
        ),
        // Catégories de menu
        SizedBox(
          height: 110,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: _menuCategories.length,
            itemBuilder: (context, index) {
              final isSelected = _selectedMenuCategory == index;
              return GestureDetector(
                onTap: () {
                  setState(() => _selectedMenuCategory = index);
                },
                child: Container(
                  width: 100,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  child: Column(
                    children: [
                      Container(
                        width: 65,
                        height: 65,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primaryRed.withValues(alpha: 0.1)
                              : Colors.grey.shade100,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          _menuCategories[index]['icon'],
                          color: isSelected
                              ? AppColors.primaryRed
                              : Colors.grey.shade600,
                          size: 28,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _menuCategories[index]['label'],
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          color: isSelected ? AppColors.black : AppColors.grey,
                          fontWeight:
                              isSelected ? FontWeight.w500 : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildAvisTab() {
    return const Center(
      child: Text(
        'Avis des clients',
        style: TextStyle(color: AppColors.grey),
      ),
    );
  }
}
