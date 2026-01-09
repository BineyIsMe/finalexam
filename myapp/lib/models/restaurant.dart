
import 'package:myapp/models/restaurant_comment.dart';

import 'restaurant_type.dart';

class Restaurant {
  List<int> stars = [0, 1, 2, 3, 4, 5];

  final List<RestaurantComment> comments;
  final String name;
  final String address;
  final RestaurantType type;
  Restaurant({required this.name, required this.address, required this.type})
    : comments = [];
  Restaurant.load({
    required this.name,
    required this.address,
    required this.type,
    required this.comments,
  });
  
  void addComment(RestaurantComment comment) {
    comments.add(comment);
  }
  double get starts {
    if (comments.isEmpty) return 0;
    int totalStart = 0;
    for (var c in comments) {
      totalStart += c.star;
    }
    return (totalStart / comments.length);
  }

}
