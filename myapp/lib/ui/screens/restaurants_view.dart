import 'package:myapp/models/restaurant_type.dart';
import 'package:myapp/ui/screens/restaurant_comments_view.dart';
import 'package:myapp/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:myapp/ui/widgets/chip/stars_chip.dart';
import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../theme.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

List<Restaurant> filterResturants(List<Restaurant> resturants, bool isFilter) {
  if (isFilter) {
    return resturants.where((r) => r.type == RestaurantType.khmer).toList();
  } else {
    return resturants;
  }
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool isChecked = false;
  Future<void> onCheckDetail(Restaurant resturant) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResturantCommentsView(resturant: resturant),
      ),
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),
      body: Column(
        children: [
          Row(
            children: [
              Checkbox(
                tristate: false,
                value: isChecked,
                onChanged: (bool? value) {
                  setState(() {
                    isChecked = value ?? false;
                  });
                },
              ),
              Text("Show Khmer restaurant"),
            ],
          ),
          SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              itemCount: filterResturants(widget.restaurants, isChecked).length,
              itemBuilder: (context, index) => Padding(
                padding: EdgeInsetsGeometry.only(bottom: 20),
                child: RestuantCard(
                  onDetail: onCheckDetail,
                  restaurant: filterResturants(
                    widget.restaurants,
                    isChecked,
                  )[index],
                ),
              ),
            ),
          ),
        ],
      ), // YOUR CODE
    );
  }
}

class RestuantCard extends StatelessWidget {
  final Restaurant restaurant;
  final void Function(Restaurant) onDetail;
  const RestuantCard({
    super.key,
    required this.restaurant,
    required this.onDetail,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onDetail(restaurant),
      child: Container(
        color: Colors.grey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(restaurant.name, style: TextStyle(fontSize: AppTexts.normal)),
            SizedBox(height: 15),
            Row(
              children: [
                StartChips(star: restaurant.starts),
                SizedBox(width: 20),
                TypeChips(restaurant: restaurant),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
