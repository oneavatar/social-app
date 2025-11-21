import 'package:flutter/material.dart';
import 'package:social_app/features/responsive/constrained_scaffold.dart';
import 'package:social_app/home/presentation/components/my_drawer.dart';
import 'package:social_app/post/presentation/pages/upolad_post_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return ConstrainedScaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
        foregroundColor: Theme.of(context).colorScheme.primary,
        actions: [
          //upload new post
          IconButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const  UpoladPostPage()),
            ),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      drawer: const MyDrawer(),
      body: Center(
        child: Text('Home Feed'),
      ),
    );
  }
}
