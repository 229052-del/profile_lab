
import 'package:flutter/material.dart';
import 'package:profile_lab/components/block.dart';
import 'package:profile_lab/components/mood_selector.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  final bool isDarkMode;
  final void Function() onToggleTheme;

  void doSomething() {
    debugPrint("Bla bla bla");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: doSomething,
          icon: const Icon(Icons.menu),
        ),
        backgroundColor: Colors.blue,
        title: const Text("Profile"),
        actions: [
          IconButton(
            icon: Icon(
              isDarkMode ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: onToggleTheme,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Text(
                "Welcome",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              ClipOval(
                child: Image.asset(
                  'assets/images/Diven.png',
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Diven",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 32,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(88.88),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.school,
                      size: 17,
                      color: Colors.white,
                    ),
                    SizedBox(width: 4),
                    Text(
                      "Student",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Profile information blocks
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final count =
                        constraints.maxWidth < 400 ? 1 : 3;

                    return GridView.count(
                      crossAxisCount: count,
                      shrinkWrap: true,
                      physics:
                          const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 0.9,
                      children: const [
                        Block(
                          "Profile",
                          "assets/images/Diven.png",
                          "Software Engineering Student",
                          colour: Colors.blue,
                        ),
                        Block(
                          "Education",
                          "assets/images/Diven.png",
                          "Bachelor of Software Engineering",
                          colour: Colors.green,
                        ),
                        Block(
                          "Student Life",
                          "assets/images/Diven.png",
                          "Learning and growing every day",
                          colour: Colors.purpleAccent,
                        ),
                      ],
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),
              const MoodSelector(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
