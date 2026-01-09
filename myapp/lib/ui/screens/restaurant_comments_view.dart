// YOUR CODE
import 'package:myapp/models/restaurant.dart';
import 'package:myapp/models/restaurant_comment.dart';
import 'package:myapp/ui/screens/restaurant_comments_form.dart';
import 'package:myapp/ui/theme.dart';
import 'package:myapp/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:myapp/ui/widgets/chip/stars_chip.dart';
import 'package:flutter/material.dart';

class ResturantCommentsView extends StatefulWidget {
  final Restaurant resturant;
  const ResturantCommentsView({super.key, required this.resturant});

  @override
  State<ResturantCommentsView> createState() => _ResturantCommentsViewState();
}

class _ResturantCommentsViewState extends State<ResturantCommentsView> {
  late List<RestaurantComment> comments;
  @override
  void initState() {
    super.initState();
    comments = widget.resturant.comments;
  }

  Future<void> addComment() async {
    final newComment = await showModalBottomSheet<RestaurantComment>(
      context: context,
      builder: (context) => ResturantCommentForm(),
    );
    if (newComment != null) {
      widget.resturant.addComment(newComment);
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Stack(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.symmetric(vertical: 25),
                color: Colors.blueAccent,
                child: Column(
                  children: [
                    Text(
                      widget.resturant.name,
                      style: TextStyle(
                        fontSize: AppTexts.large,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      widget.resturant.address,
                      style: TextStyle(fontSize: AppTexts.normal),
                    ),
                    SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TypeChips(restaurant: widget.resturant),
                        SizedBox(width: 16),
                        StartChips(star: widget.resturant.starts),
                      ],
                    ),
                  ],
                ),
              ),
              Expanded(
                child: (comments.isEmpty)
                    ? Center(
                        child: Text(
                          "No Comments",
                          style: TextStyle(fontSize: AppTexts.normal),
                        ),
                      )
                    : ListView.builder(
                        itemCount: widget.resturant.comments.length,
                        itemBuilder: (context, index) {
                          final comment = widget.resturant.comments[index];
                          return Container(
                            margin: EdgeInsets.only(bottom: 10),
                            padding: EdgeInsets.symmetric(
                              vertical: 10,
                              horizontal: 10,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.grey.shade200,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  comment.comment,
                                  style: TextStyle(fontSize: AppTexts.normal),
                                ),
                                Text(
                                  comment.star.toString(),
                                  style: TextStyle(fontSize: AppTexts.normal),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
          Positioned(
            bottom: 16,
            right: 16,
            child: FloatingActionButton(
              heroTag: "addCommentFab",
              backgroundColor: Colors.blueAccent,
              onPressed: addComment,
              child: const Icon(Icons.add, color: Colors.white, size: 32),
            ),
          ),
        ],
      ),
    );
  }
}
