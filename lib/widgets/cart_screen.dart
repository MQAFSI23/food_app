import 'package:flutter/material.dart';
import 'package:food_app/models/cart.dart';
import 'package:food_app/services/cart_service.dart';
import 'package:food_app/utilities/utils.dart';

class CartScreen extends StatelessWidget {
  final CartService cartService;
  final VoidCallback onClose;

  const CartScreen(
      {super.key, required this.cartService, required this.onClose});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: cartService,
      builder: (context, child) {
        return Material(
          elevation: 16.0,
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
          color: bgcolor2,
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context),
                const Divider(color: Colors.grey),

                if (cartService.items.isEmpty)
                  _buildEmptyCart()
                else
                  _buildCartList(),
                const Divider(color: Colors.grey),
                _buildFooter(context),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 12, top: 12, bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            "My Cart",
            style: TextStyle(
                color: white, fontSize: 22, fontWeight: FontWeight.bold),
          ),
          IconButton(
            icon: const Icon(Icons.close, color: white),
            onPressed: onClose,
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyCart() {
    return const Expanded(
      child: Center(
        child: Text(
          "Your cart is empty",
          style: TextStyle(color: Colors.grey, fontSize: 18),
        ),
      ),
    );
  }

  Widget _buildCartList() {
    return Expanded(
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: cartService.items.length,
        itemBuilder: (context, index) {
          final item = cartService.items[index];
          return _buildCartItemTile(item);
        },
      ),
    );
  }

  Widget _buildCartItemTile(CartItem item) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              item.food.image,
              width: 70,
              height: 70,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.food.name,
                  style: const TextStyle(
                      color: white, fontSize: 16, fontWeight: FontWeight.w500),
                ),
                Text(
                  item.selectedAdditive.name,
                  style: const TextStyle(color: Colors.grey, fontSize: 14),
                ),
                Text(
                  "Rp${item.itemTotalPrice.toInt()}",
                  style: const TextStyle(
                      color: primaryclr,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          Row(
            children: [
              _buildCounterButton(
                  icon: Icons.remove,
                  onTap: () => cartService.decrementItem(item)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  item.quantity.toString(),
                  style: const TextStyle(color: white, fontSize: 18),
                ),
              ),
              _buildCounterButton(
                  icon: Icons.add,
                  onTap: () => cartService.incrementItem(item)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildCounterButton(
      {required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 30,
        width: 30,
        decoration:
            BoxDecoration(color: bgcolor, shape: BoxShape.circle, border: Border.all(color: Colors.grey)),
        child: Center(child: Icon(icon, color: white, size: 16)),
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Total:",
                style: TextStyle(color: Colors.grey, fontSize: 18),
              ),
              Text(
                "Rp${cartService.totalPrice.toInt()}",
                style: const TextStyle(
                    color: white, fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryclr,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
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
              child: const Text(
                "Checkout",
                style: TextStyle(
                    color: white, fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}