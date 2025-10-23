class Food {
  String name;
  String rating;
  String time;
  String image;
  String description;
  double price;
  List<String> tags;
  bool isFavorite;

  Food({
    required this.name,
    required this.rating,
    required this.time,
    required this.image,
    required this.description,
    required this.price,
    required this.tags,
    this.isFavorite = false,
  });
}

List<Food> foodList = [
  Food(
      name: "Burger",
      rating: " 4.8 (125)",
      time: " 15-25 min",
      image:
          "assets/images/burger.jpg",
      description:
          "Delicious burgers with premium beef, fresh vegetables, and our special sauce. The perfect choice for a quick and filling lunch.",
      price: 25_000,
      tags: ['Beef', 'Fast Food', 'Vegetables', 'French Fries', 'Special Sauce']),
  Food(
      name: "Pizza",
      rating: " 4.1 (122)",
      time: " 15-23 min",
      image: "assets/images/pizza.jpg",
      description:
          "Classic margherita pizza topped with cherry tomatoes, fresh mozzarella cheese, and basil leaves. Made with gluten-free dough.",
      price: 85_000,
      tags: ['Mozzarella Cheese', 'Tomato', 'Basil Leaves']),
  Food(
      name: "Sushi",
      rating: " 4.3 (123)",
      time: " 13-23 min",
      image: "assets/images/sushi.webp",
      description:
          "A set of premium sushi rolls, consisting of salmon rolls, tuna rolls, and California rolls. Served with wasabi and ginger.",
      price: 32_000,
      tags: ['Salmon', 'Tuna', 'Wasabi']),
  Food(
      name: "Salad",
      rating: " 4.4 (124)",
      time: " 12-25 min",
      image: "assets/images/salad.jpg",
      description:
          "A simple yet refreshing green salad with vinaigrette dressing. A healthy choice to accompany your day.",
      price: 21_000,
      tags: ['Healthy', 'Vinaigrette Dressing', 'Vegan']),
];