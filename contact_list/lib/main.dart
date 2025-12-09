import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  List<Map<String, String>> list = [
    {
      "name": "Azamat Urozimbetov",
      "job": "Android Developer",
      "image": "assets/images/img1.jpg",
    },
    {
      "name": "Muhammadjon Urozimbetov",
      "job": "Android Developer",
      "image": "assets/images/img2.jpg",
    },
    {
      "name": "Sherxon Urozimbetov",
      "job": "Android Developer",
      "image": "assets/images/img3.jpg",
    },
    {
      "name": "rajabboy Urozimbetov",
      "job": "Android Developer",
      "image": "assets/images/img4.jpg",
    },
  ];

  void deleteUser(String name) {
    setState(() {
      list.removeWhere((item) => item["name"] == name);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Contact List App',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Contact List'),
          centerTitle: true,
          backgroundColor: Colors.teal,
        ),
        body: list.isEmpty
            ? const Center(
                child: Text(
                  'No contacts available',
                  style: TextStyle(fontSize: 18),
                ),
              )
            : ListView(
                padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                children: list.map((user) {
                  return UserContact(
                    name: user["name"]!,
                    job: user["job"]!,
                    image: user["image"]!,
                    deleteUser: () => deleteUser(user["name"]!),
                  );
                }).toList(),
              ),
      ),
    );
  }
}

class UserContact extends StatelessWidget {
  final String name;
  final String job;
  final String image;
  final VoidCallback deleteUser;

  const UserContact({
    super.key,
    required this.name,
    required this.job,
    required this.image,
    required this.deleteUser,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(name),
        subtitle: Text(job),
        trailing: IconButton(
          onPressed: deleteUser,
          icon: const Icon(Icons.delete, color: Colors.red),
        ),
        leading: CircleAvatar(
          foregroundImage: AssetImage(image),
          child: const Icon(Icons.person),
        ),
      ),
    );
  }
}
