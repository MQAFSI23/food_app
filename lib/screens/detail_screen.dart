import 'package:flutter/material.dart';
import 'package:food_app/models/cart.dart';
import 'package:food_app/models/food.dart';
import 'package:food_app/services/cart_service.dart';
import 'package:food_app/utilities/utils.dart';

class DetailScreen extends StatefulWidget {
  final Food foodInfo;
  final CartService cartService;
  const DetailScreen({super.key, required this.foodInfo, required this.cartService});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final List<Additive> additives = [
    Additive(
        name: "None",
        price: 0.0,
        icon: Icons.not_interested_outlined,
        iconColor: Colors.white),
    Additive(
        name: "Cream Cheese",
        price: 7000.0,
        icon: Icons.icecream_outlined,
        iconColor: Colors.pink.shade100),
    Additive(
        name: "Avocado",
        price: 5000.0,
        icon: Icons.spa_outlined,
        iconColor: Colors.greenAccent),
    Additive(
        name: "Tomato",
        price: 3000.0,
        icon: Icons.circle_outlined,
        iconColor: Colors.red),
  ];

  int _selectedAdditiveIndex = 0;
  int _itemCount = 1;

  void _incrementItem() {
    setState(() {
      _itemCount++;
    });
  }

  void _decrementItem() {
    setState(() {
      if (_itemCount > 1) {
        _itemCount--;
      }
    });
  }

  void _toggleFavorite() {
    setState(() {
      widget.foodInfo.isFavorite = !widget.foodInfo.isFavorite;
    });
  }

  void _addItemToCart() {
    final selectedAdditive = additives[_selectedAdditiveIndex];
    widget.cartService.addToCart(widget.foodInfo, _itemCount, selectedAdditive);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: primaryclr,
        content: Text(
          "${widget.foodInfo.name} x$_itemCount added to cart!",
          style: const TextStyle(color: white, fontWeight: FontWeight.bold),
        ),
        duration: const Duration(seconds: 2),
      ),
    );

    Navigator.of(context).pop();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgcolor,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1400),
                child: isMobile(context)
                    ? _buildMobileLayout(context)
                    : _buildDesktopLayout(context),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildImageSection(context),
          _buildDetailsSection(context, isMobile: true),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: SingleChildScrollView(
            child: _buildImageSection(context, isMobile: false),
          ),
        ),
        Expanded(
          flex: 3,
          child: SingleChildScrollView(
            child: _buildDetailsSection(context, isMobile: false),
          ),
        ),
      ],
    );
  }

  Widget _buildImageSection(BuildContext context, {bool isMobile = true}) {
    return Stack(
      children: [
        Hero(
          tag: widget.foodInfo.image,
          child: Container(
            height: isMobile ? getScreenSize(context).height * 0.3 : 400,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage(widget.foodInfo.image),
              ),
              borderRadius: isMobile
                  ? null
                  : const BorderRadius.only(
                      topLeft: Radius.circular(15),
                      bottomLeft: Radius.circular(15),
                    ),
            ),
          )
        ),
        Positioned(
          top: 12,
          left: 12,
          child: InkWell(
            onTap: () => Navigator.of(context).pop(),
            child: Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: const Color(0xff757283).withValues(alpha: 0.5)),
              child: const Center(
                  child: Icon(
                Icons.arrow_back_ios_new,
                color: white,
                size: 20,
              )),
            ),
          ),
        ),
        Positioned(
          top: 12,
          right: 12,
          child: InkWell(
            onTap: _toggleFavorite,
            child: Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: const Color(0xff757283).withValues(alpha: 0.5)),
              child: Center(
                  child: Icon(
                widget.foodInfo.isFavorite
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: widget.foodInfo.isFavorite ? primaryclr : white,
              )),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDetailsSection(BuildContext context, {bool isMobile = true}) {
    return Padding(
      padding: EdgeInsets.all(isMobile ? 12.0 : 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          Text(
            widget.foodInfo.name,
            style: const TextStyle(
                fontSize: 21.5, fontWeight: FontWeight.bold, color: white),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.star, color: Color(0xffFCD506), size: 16),
              Text(
                widget.foodInfo.rating,
                style: const TextStyle(fontSize: 12.5, color: white),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Rp${widget.foodInfo.price.toInt()}",
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold, color: white),
              ),
              Row(
                children: [
                  _buildCounterButton(icon: Icons.remove, onTap: _decrementItem),
                  SizedBox(width: isMobile ? 16 : 20),
                  Text(
                    "$_itemCount",
                    style: const TextStyle(
                        fontSize: 22,
                        color: white,
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: isMobile ? 16 : 20),
                  _buildCounterButton(icon: Icons.add, onTap: _incrementItem),
                ],
              )
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: widget.foodInfo.tags.map((tag) => Chip(
                label: Text(tag),
                backgroundColor: primaryclr,
                labelStyle:
                    const TextStyle(color: Colors.white),
                padding: const EdgeInsets.symmetric(
                    horizontal: 4, vertical: 0),
              )).toList(),
          ),
          const SizedBox(height: 10),
          Text(
            widget.foodInfo.description,
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey[400],
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            "Choose Additive",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: white,
            ),
          ),
          const SizedBox(height: 10),
          _buildAdditiveRow(
            additive: additives[0],
            value: 0,
          ),
          const SizedBox(height: 15),
          _buildAdditiveRow(
            additive: additives[1],
            value: 1,
          ),
          const SizedBox(height: 15),
          _buildAdditiveRow(
            additive: additives[2],
            value: 2,
          ),
          const SizedBox(height: 15),
          _buildAdditiveRow(
            additive: additives[3],
            value: 3,
          ),
          const SizedBox(height: 25),
          Center(
            child: InkWell(
              onTap: _addItemToCart,
              child: Container(
                height: 50,
                width: isMobile ? 250 : 300,
                decoration: BoxDecoration(
                  color: primaryclr,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Text(
                    "Add to card",
                    style: TextStyle(
                      fontSize: 15,
                      color: white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: isMobile ? 15 : 0),
        ],
      ),
    );
  }

  Widget _buildCounterButton(
      {required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 35,
        width: 35,
        decoration: const BoxDecoration(color: bgcolor2, shape: BoxShape.circle),
        child: Center(child: Icon(icon, color: white)),
      ),
    );
  }

  Widget _buildAdditiveRow({
    required Additive additive,
    required int value,
  }) {
    return Row(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: const Color(0xff3A3843),
          child: Icon(additive.icon, color: additive.iconColor, size: 30),
        ),
        const SizedBox(width: 12),
        Text(
          additive.name,
          style: const TextStyle(
              color: white, fontSize: 16, fontWeight: FontWeight.w500),
        ),
        const Spacer(),
        Text(
          "Rp${additive.price.toInt()}",
          style: const TextStyle(color: white, fontSize: 16),
        ),
        Radio<int>(
            value: value,
            groupValue: _selectedAdditiveIndex,
            activeColor: primaryclr,
            onChanged: (int? newValue) {
              setState(() {
                _selectedAdditiveIndex = newValue!;
              });
            }),
      ],
    );
  }
}