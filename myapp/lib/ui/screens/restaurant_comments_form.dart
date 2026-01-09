import 'package:myapp/models/restaurant_comment.dart';
import 'package:myapp/ui/theme.dart';
import 'package:flutter/material.dart';



class ResturantCommentForm extends StatefulWidget {
  const ResturantCommentForm({super.key});

  @override
  State<ResturantCommentForm> createState() {
    return _ResturantCommentFormState();
  }
}

class _ResturantCommentFormState extends State<ResturantCommentForm> {
  final _commentController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  int star = 0;
  @override
  void dispose() {
    super.dispose();
    _commentController.dispose();
  }

  void onComment() {
    if (!_formKey.currentState!.validate()) return;
    final newComment = RestaurantComment(
      comment: _commentController.text,
      star: star,
    );
    Navigator.pop(context, newComment);
  }

  int rate = 0;
  void onRate(int value) {
    setState(() {
      star = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              "How was your Dinner?",
              style: TextStyle(fontSize: AppTexts.large),
            ),
            

            DropdownButtonFormField<int>(
              initialValue: 0,
              items: star.map(
                    (s) => DropdownMenuItem<int>(
                      value: s,
                      child: Row(
                        children: [SizedBox(width: 10), Text(s.toString())],
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    star = value;
                  });
                }
              },
            ),
            
            const SizedBox(height: 10),
            TextFormField(
              controller: _commentController,
              maxLength: 50,
              decoration: InputDecoration(
                label: Text(
                  'Any Feedback?',
                  style: TextStyle(fontSize: AppTexts.normal),
                ),
              ),
              validator: (value) => value == null || value.isEmpty
                  ? "Enter comment"
                  : null,
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: onComment,
                  child: const Text('Comment'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
