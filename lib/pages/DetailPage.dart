import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../Services.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({super.key});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final TextEditingController _controller = TextEditingController();
  final _random=Random();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Post",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.black,
          ),
        ),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        elevation: 1,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(10),
                children: [
                  // Post Title & Body
                  const Text(
                    "Weekend Gateway",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Just returned from a fantastic weekend trip to the mountains. "
                    "The views were breathtaking, and fresh air was so refreshing. "
                    "Already planned our next adventure!",
                  ),
                  const SizedBox(height: 10),

                  // Reactions row
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildIconAndCount(
                          icon: CupertinoIcons.heart,
                          count: 67,
                        ),
                        _buildIconAndCount(
                          icon: Icons.message_outlined,
                          count: 32,
                        ),
                        _buildIconAndCount(
                          icon: CupertinoIcons.share,
                          count: 5,
                        ),
                      ],
                    ),
                  ),

                  Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(5),
                      ),
                      width: 150,
                      padding: EdgeInsets.all(10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text("Most Relevant"),
                          Icon(Icons.arrow_drop_down),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Comments
                  ListView(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      _buildCommentTile(
                        name: "Sophia Clark",
                        comment: "Sound amazing where exactly did you go?",
                        thumbUps: 25,
                        thumbDown: 2,
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: EdgeInsets.only(left: 50),
                        // color: Colors.grey,
                        width: double.infinity,
                        child: Column(
                          children: [
                            _buildCommentTile(
                              name: "Ethan Carter",
                              comment: "I am so jealous! I need a break too",
                              thumbDown: 1,
                              thumbUps: 18,
                            ),
                            SizedBox(height: 20),
                            _buildCommentTile(
                              name: "Olivia Bennett",
                              comment: "The mountains are calling and i must go!",
                              thumbDown: 3,
                              thumbUps: 30,
                            ),


                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 80), // leave space for input
                ],
              ),
            ),

            // Message Input Field
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              color: Colors.white,
              child: Row(
                children: [
                  const CircleAvatar(
                  backgroundColor: Colors.grey,
                    backgroundImage: NetworkImage(Services.AvatarApi),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: InputDecoration(
                        hintText: "Add a comment...",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide.none,
                        ),
                        fillColor: Colors.grey[200],
                        filled: true,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 5,
                        ),
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.send),
                          onPressed: () {},
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCommentTile({
    required String name,
    required String comment,
    int thumbUps = 25,
    int thumbDown = 2,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         CircleAvatar(
          backgroundColor: Colors.black38,
          //child: Icon(Icons.person),
          backgroundImage: NetworkImage( Services.AvatarApi),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 6),
                  const Text(
                    "Nov 12",
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
              Text(comment),
              const SizedBox(height: 5),
              Row(
                children: [
                  _buildIconAndCount(
                    icon: Icons.thumb_up_alt_outlined,
                    count: thumbUps,
                  ),
                  const SizedBox(width: 20),
                  _buildIconAndCount(
                    icon: Icons.thumb_down_alt_outlined,
                    count: thumbDown,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildIconAndCount({required IconData icon, required int count}) {
    return Row(
      children: [
        Icon(icon, size: 18),
        const SizedBox(width: 5),
        Text(count.toString()),
      ],
    );
  }
}
