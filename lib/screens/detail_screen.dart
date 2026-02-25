import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:food_app/services/restaurant_provider.dart';
import 'package:food_app/models/models.dart';

class DetailScreen extends StatefulWidget {
  final String id;
  const DetailScreen({super.key, required this.id});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final _nameController = TextEditingController();
  final _reviewController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) {
        Provider.of<RestaurantProvider>(context, listen: false).fetchDetail(widget.id);
      }
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _reviewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<RestaurantProvider>(
        builder: (context, prov, _) {
          final state = prov.detailState;

          if (state is LoadingState) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ErrorState<RestaurantDetail>) {
            return Center(child: Text(state.message));
          } else if (state is SuccessState<RestaurantDetail>) {
            final resto = state.data;

            return CustomScrollView(
              slivers: [
                SliverAppBar(
                  expandedHeight: 250.0,
                  pinned: true,
                  flexibleSpace: FlexibleSpaceBar(
                    title: Text(resto.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    background: Hero(
                      tag: resto.id,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.network(
                            'https://restaurant-api.dicoding.dev/images/medium/${resto.pictureId}',
                            fit: BoxFit.cover,
                          ),
                          const DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [Colors.transparent, Colors.black87],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  const Icon(Icons.location_on, color: Colors.red),
                                  const SizedBox(width: 4),
                                  Expanded(
                                    child: Text(
                                      resto.city, 
                                      style: const TextStyle(fontSize: 16),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            Row(
                              children: [
                                const Icon(Icons.star, color: Colors.orange),
                                const SizedBox(width: 4),
                                Text('${resto.rating} / 5.0', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(resto.address, style: const TextStyle(color: Colors.grey)),
                        
                        const SizedBox(height: 24),
                        const Text("Tentang Restoran", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Text(resto.description, style: const TextStyle(height: 1.5)),
                        
                        const SizedBox(height: 24),
                        const Text("Menu Makanan", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8, runSpacing: 8,
                          children: resto.foods.map((food) => Chip(
                            label: Text(food),
                            backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                            side: BorderSide.none,
                          )).toList(),
                        ),

                        const SizedBox(height: 24),
                        const Text("Menu Minuman", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8, runSpacing: 8,
                          children: resto.drinks.map((drink) => Chip(
                            label: Text(drink),
                            backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
                            side: BorderSide.none,
                          )).toList(),
                        ),

                        const Divider(height: 60, thickness: 1),

                        const Text("Bagikan Pengalamanmu", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _nameController,
                          decoration: InputDecoration(
                            labelText: 'Nama Kamu',
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                            isDense: true,
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _reviewController,
                          maxLines: 3,
                          decoration: InputDecoration(
                            labelText: 'Tulis ulasanmu di sini...',
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                            alignLabelWithHint: true,
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            onPressed: () {
                              if (_nameController.text.isNotEmpty && _reviewController.text.isNotEmpty) {
                                prov.addReview(resto.id, _nameController.text, _reviewController.text);
                                _nameController.clear();
                                _reviewController.clear();
                                FocusScope.of(context).unfocus();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Ulasan berhasil dikirim!')),
                                );
                              }
                            },
                            child: const Text('Kirim Ulasan', style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        ),

                        const SizedBox(height: 32),
                        const Text("Apa Kata Mereka?", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        
                        ...resto.reviews.map((review) => Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          elevation: 1,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        review.name, 
                                        style: const TextStyle(fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Text(review.date, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(review.review),
                              ],
                            ),
                          ),
                        )),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}