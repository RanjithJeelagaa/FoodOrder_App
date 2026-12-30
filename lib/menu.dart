/// Builds three variations of each dish in the sample menu.
List<Map<String, dynamic>> buildMenuItems() {
  final List<Map<String, dynamic>> result = [];
  final categories = {
    'Biryani': [
      'Hyderabadi Biryani',
      'Ambur Biryani',
      'Kolkata Biryani',
      'Lucknowi Biryani',
      'Chettinad Biryani',
      'Malabar Biryani',
    ],
    'KFC': ['Zinger Burger', 'Hot Shot', 'Chicken Popcorn', 'Classic Burger'],
    'Pizza': [
      'Margherita',
      'Pepperoni',
      'BBQ Chicken',
      'Veggie Supreme',
      'Four Cheese',
    ],
    'Indian': ['Paneer Tikka', 'Butter Naan', 'Dal Makhani', 'Aloo Paratha'],
    'Dessert': ['Chocolate Cake', 'Gulab Jamun', 'Rasmalai', 'Brownie'],
    'FastFood': ['Veg Burger', 'Fries', 'Wrap', 'Hotdog'],
  };

  final imageUrls = {
    'Biryani':
        'https://images.unsplash.com/photo-1604908177522-8a2e3d1f4f7b?auto=format&fit=crop&w=800&q=80',
    'KFC':
        'https://images.unsplash.com/photo-1606756791111-4d7e0b6fcee6?auto=format&fit=crop&w=800&q=80',
    'Pizza':
        'https://images.unsplash.com/photo-1548365328-8b8490b6b7e7?auto=format&fit=crop&w=800&q=80',
    'Indian':
        'https://images.unsplash.com/photo-1600891964599-f61ba0e24092?auto=format&fit=crop&w=800&q=80',
    'Dessert':
        'https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=800&q=80',
    'FastFood':
        'https://images.unsplash.com/photo-1550547660-d9450f859349?auto=format&fit=crop&w=800&q=80',
  };

  int counter = 1;
  categories.forEach((cat, names) {
    for (var name in names) {
      // create few variations to reach >50 items
      for (int v = 0; v < 3; v++) {
        result.add({
          'id': counter,
          'name': v == 0 ? name : '$name ${v + 1}',
          'image': imageUrls[cat],
          'price': 100 + (counter % 10) * 25, // varied price
          'quality': (v == 0)
              ? 'Premium'
              : (v == 1)
              ? 'Fresh'
              : 'Chef Special',
          'quantity': (cat == 'Pizza'
              ? 'Medium'
              : (cat == 'Biryani'
                    ? '350g'
                    : (cat == 'Dessert' ? '1 pc' : '1 pc'))),
          'nearRestaurants': [
            'Nearby ${counter % 5 + 1}',
            'Nearby ${counter % 7 + 1}',
          ],
          'category': cat,
        });
        counter++;
      }
    }
  });

  // Ensure at least 60 items
  while (result.length < 60) {
    result.add({
      'id': counter,
      'name': 'Special Item $counter',
      'image': imageUrls.values.toList()[counter % imageUrls.length],
      'price': 150 + (counter % 8) * 20,
      'quality': 'Special',
      'quantity': '1 pc',
      'nearRestaurants': ['Local ${counter % 3 + 1}'],
      'category': 'Special',
    });
    counter++;
  }

  return result;
}
