import 'dart:math';

import 'package:assignmentoraxtech/pages/DetailPage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../Models/UserModels.dart';
import '../Provider/ListsProvider.dart';
import '../Services.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  late Listsprovider _provider;
  final Random _random = Random();
  final List<String> _names = [
    "Sophia Bennett",
    "Ethan Carter",
    "Olivia Davis",
    "Liam Johnson",
    "Ava Wilson",
  ];
  final List<String> _dates = ["1d", "2d", "3d", "4d", "5d"];

  int _selectedIndex = 0;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _provider = Provider.of<Listsprovider>(context, listen: false);
      _loadMessages();
    });
  }

  Future<void> _loadMessages() async {
    List<dynamic>? messages = await Services().getPosts();
    final List<Usermodel> users = [];
    if (messages == null) return;

    for (int i = 0; i < messages.length; i++) {
      int randIndex = _random.nextInt(_names.length);
      String avatarUrl = "${Services.AvatarApi}?u=${_random.nextInt(10000)}";
      users.add(
        Usermodel(
          name: _names[i % _names.length],
          message: messages[i]['body'],
          time: _dates[randIndex],
          image: avatarUrl,
        ),
      );
    }

    _provider.setLists(users);

    setState(() => _loading = false);
  }

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final users = context.watch<Listsprovider>().Messages;

    final pages = [
      _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              key: PageStorageKey("homePageKey"),
              itemCount: users.length,
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    ListTile(
                      leading: CircleAvatar(
                        backgroundImage: NetworkImage(users[index].image!),
                        radius: 30,
                      ),
                      title: Text(users[index].name),
                      subtitle: Text(users[index].message),
                      trailing: Text(users[index].time),
                    ),
                    const Divider(thickness: 2),
                  ],
                );
              },
            ),
      const Center(child: Text("Search")),
      const Center(child: Text("Add")),
      const Center(child: Text("Favorite")),
      const Center(child: Text("Profile")),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Threads",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                CupertinoPageRoute(builder: (context) => DetailPage()),
              );
            },
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: "Home",
            tooltip: "Home",
          ),
          NavigationDestination(
            icon: Icon(Icons.search),
            label: "Search",
            tooltip: "Search",
          ),
          NavigationDestination(
            icon: Icon(Icons.add),
            label: "Add",
            tooltip: "Add Post",
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite),
            label: "Favorite",
            tooltip: "Favorite",
          ),
          NavigationDestination(
            icon: Icon(Icons.person),
            label: "Profile",
            tooltip: "Profile",
          ),
        ],
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onItemTapped,
        backgroundColor: Colors.grey,
        indicatorColor: Colors.black54,
        animationDuration: const Duration(seconds: 1),
      ),
    );
  }
}
