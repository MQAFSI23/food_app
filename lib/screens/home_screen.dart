import 'package:flutter/material.dart';
import 'package:food_app/models/food.dart';
import 'package:food_app/services/cart_service.dart';
import 'package:food_app/utilities/utils.dart';
import 'package:food_app/screens/detail_screen.dart';
import 'package:food_app/widgets/cart_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  late List<Food> allFoods;
  List<Food> displayedFoods = [];
  List<Food> favoriteFoods = [];
  late final CartService _cartService;
  bool _isCartOpen = false;

  @override
  void initState() {
    super.initState();
    _cartService = CartService();
    allFoods = foodList
        .map((food) => Food(
              name: food.name,
              rating: food.rating,
              time: food.time,
              image: food.image,
              description: food.description,
              price: food.price,
              tags: food.tags,
              isFavorite: food.isFavorite,
            ))
        .toList();
    displayedFoods = List.from(allFoods);
    _updateFavorites();
    _searchController.addListener(_filterFoods);
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterFoods);
    _searchController.dispose();
    _cartService.dispose();
    super.dispose();
  }

  void _filterFoods() {
    String query = _searchController.text.toLowerCase();
    setState(() {
      displayedFoods = allFoods.where((food) {
        final nameMatch = food.name.toLowerCase().contains(query);
        final tagMatch =
            food.tags.any((tag) => tag.toLowerCase().contains(query));
        return nameMatch || tagMatch;
      }).toList();
    });
  }

  void _updateFavorites() {
    setState(() {
      favoriteFoods = allFoods.where((food) => food.isFavorite).toList();
    });
  }

  void _toggleFavorite(Food food) {
    setState(() {
      food.isFavorite = !food.isFavorite;
      _updateFavorites();
    });
  }

  void _navigateToDetail(Food food) {
    FocusScope.of(context).unfocus();
    
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: ((context) => DetailScreen(
              foodInfo: food,
              cartService: _cartService,
            )),
      ),
    ).then((_) {
      _updateFavorites();
    });
  }

  void _toggleCart() {
    FocusScope.of(context).unfocus();
    
    setState(() {
      _isCartOpen = !_isCartOpen;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgcolor,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final panelWidth = isTabletOrDesktop(context)
                ? constraints.maxWidth * 0.5 // 1/2 di desktop
                : constraints.maxWidth * 0.9; // 90% di mobile

            // Stack untuk menumpuk panel cart di atas Main Screen
            return Stack(
              children: [
                // Main Screen (HomeScreen)
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1200),
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20.0, vertical: 25.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildHeader(),
                            const SizedBox(height: 25),
                            _buildGreeting(),
                            const SizedBox(height: 27),
                            _buildSearchAndFilter(),
                            const SizedBox(height: 27),
                            _buildCategoryList(),
                            const SizedBox(height: 27),
                            const Text(
                              "Favorites",
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                color: white,
                                fontSize: 21,
                              ),
                            ),
                            const SizedBox(height: 20),
                            _buildFavoritesSection(constraints),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // Scrim (Latar belakang gelap saat panel terbuka)
                if (_isCartOpen)
                  GestureDetector(
                    onTap: _toggleCart,
                    child: Container(
                      color: Colors.black.withValues(alpha: 0.5),
                    ),
                  ),

                _buildCartPanel(constraints, panelWidth),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildCartPanel(BoxConstraints constraints, double panelWidth) {
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      top: 0,
      bottom: 0,
      left: _isCartOpen ? 0 : -panelWidth,
      width: panelWidth,
      child: CartScreen(
        cartService: _cartService,
        onClose: _toggleCart,
      ),
    );
  }

Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AnimatedBuilder(
          animation: _cartService,
          builder: (context, child) {
            return InkWell(
              onTap: _toggleCart,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                        color: bgcolor2.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(50)),
                    child:
                        const Icon(Icons.shopping_basket_outlined, color: white),
                  ),

                  if (_cartService.totalItemCount > 0)
                    Positioned(
                      top: -4,
                      right: -4,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: primaryclr,
                          shape: BoxShape.circle,
                          border: Border.all(color: bgcolor, width: 2),
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 20,
                          minHeight: 20,
                        ),
                        child: Center(
                          child: Text(
                            _cartService.totalItemCount.toString(),
                            style: const TextStyle(
                              color: white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
        const Column(
          children: [
            Text(
              "Food-Q",
              style: TextStyle(
                  color: primaryclr, fontSize: 21, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "Deliver to",
              style: TextStyle(
                  color: white, fontSize: 17, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 2),
            Text(
              "Antang BTP",
              style: TextStyle(color: white, fontSize: 15),
            ),
          ],
        ),
        Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
              image: const DecorationImage(
                fit: BoxFit.cover,
                image: NetworkImage(
                    "https://cdn-icons-png.flaticon.com/128/1999/1999625.png"),
              ),
              color: bgcolor2,
              borderRadius: BorderRadius.circular(50)),
        ),
      ],
    );
  }
  
  Widget _buildGreeting() {
    return const Text(
      "What would you like\nto order",
      style: TextStyle(
        fontWeight: FontWeight.bold,
        color: white,
        fontSize: 21,
      ),
    );
  }

  Widget _buildSearchAndFilter() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: SizedBox(
            height: 50,
            child: TextFormField(
              controller: _searchController,
              style: const TextStyle(color: white),
              cursorColor: primaryclr,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                hintText: "Find for food or tag name...",
                hintStyle: const TextStyle(color: Colors.grey),
                fillColor: bgcolor2,
                filled: true,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: primaryclr),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            color: bgcolor2,
            borderRadius: BorderRadius.circular(15),
          ),
          child: IconButton(
            icon: const Icon(Icons.tune, color: white),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: Colors.redAccent,
                  content: Text(
                    "Under Development",
                    style: const TextStyle(color: white, fontWeight: FontWeight.bold),
                  ),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryList() {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        shrinkWrap: true,
        physics: const ScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: displayedFoods.length,
        itemBuilder: ((context, index) {
          final food = displayedFoods[index];
          return Padding(
            padding: const EdgeInsets.all(5.0),
            child: InkWell(
              onTap: () => _navigateToDetail(food),
              child: Container(
                width: 100,
                decoration: BoxDecoration(
                  color: bgcolor2.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(55),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Column(
                    children: [
                      Container(
                        height: 80,
                        width: 80,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: AssetImage(food.image)),
                          shape: BoxShape.circle),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        food.name,
                        style: const TextStyle(color: white),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildFavoritesSection(BoxConstraints constraints) {
    if (favoriteFoods.isEmpty) {
      return SizedBox(
        height: 350,
        child: const Center(
          child: Padding(
            padding: EdgeInsets.all(32.0),
            child: Text(
              "You have no favorites yet",
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
          ),
        ),
      );
    }

    // ListView horizontal di mobile
    if (constraints.maxWidth < kMobileBreakpoint) {
      return SizedBox(
        height: 350,
        child: ListView.builder(
          shrinkWrap: true,
          physics: const ScrollPhysics(),
          scrollDirection: Axis.horizontal,
          itemCount: favoriteFoods.length,
          itemBuilder: ((context, index) {
            final food = favoriteFoods[index];
            return Padding(
              padding: const EdgeInsets.all(7.0),
              child: _buildFoodCard(food, isMobile: true),
            );
          }),
        ),
      );
    // GridView di tablet/desktop
    } else {
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 300,
          childAspectRatio: 0.85,
          mainAxisSpacing: 15,
          crossAxisSpacing: 15,
        ),
        itemCount: favoriteFoods.length,
        itemBuilder: (context, index) {
          final food = favoriteFoods[index];
          return _buildFoodCard(food, isMobile: false);
        },
      );
    }
  }

  List<Widget> _buildTagChips(List<String> tags) {
    List<Widget> chips = [];

    Widget createChip(String label) {
      return Chip(
        label: Text(label),
        backgroundColor: primaryclr,
        labelStyle: const TextStyle(
            color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500),
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 0),
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      );
    }

    if (tags.length <= 2) {
      chips = tags.map((tag) => createChip(tag)).toList();
    } else {
      chips.add(createChip(tags[0]));
      chips.add(createChip(tags[1]));

      int remaining = tags.length - 2;
      chips.add(createChip("+$remaining")); // Tampilkan chip +n
    }

    return chips;
  }

  Widget _buildFoodCard(Food food, {bool isMobile = false}) {
    return Stack(
      children: [
        InkWell(
          onTap: () => _navigateToDetail(food),
          child: Container(
            width: isMobile ? 280 : null,
            decoration: BoxDecoration(
              color: bgcolor2.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child:
                  Hero(
                    tag: food.image,
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: AssetImage(food.image),
                        ),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(15),
                          topRight: Radius.circular(15),
                        ),
                      ),
                    )
                  )
                ),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              food.name,
                              style: const TextStyle(
                                  color: white,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w500),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Row(
                            children: [
                              const Icon(Icons.alarm, size: 16, color: white),
                              Text(
                                food.time,
                                style: const TextStyle(
                                    fontSize: 15, color: white),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          const Icon(
                            Icons.star,
                            color: Color(0xffFCD506),
                            size: 16,
                          ),
                          Text(
                            food.rating,
                            style:
                                const TextStyle(fontSize: 14.5, color: white),
                          ),
                        ],
                      ),
                      const SizedBox(height: 9),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: _buildTagChips(food.tags),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: 6,
          right: 6,
          child: InkWell(
            onTap: () => _toggleFavorite(food),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration:
                  BoxDecoration(color: bgcolor2.withValues(alpha: 0.5), shape: BoxShape.circle),
              child: Icon(
                food.isFavorite ? Icons.favorite : Icons.favorite_border,
                size: 25,
                color: food.isFavorite ? primaryclr : white,
              ),
            ),
          ),
        )
      ],
    );
  }
}