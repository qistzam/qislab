import "package:flutter/material.dart";
import 'package:myapp/components/block.dart';
import 'package:myapp/components/mood_selector.dart';

class HomePage extends StatelessWidget{
  final bool isDarkMode;
  final void Function() onToggleTheme;

  const HomePage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  void doSomething(){
    print ("im tired asf");
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
       leading: IconButton(
        onPressed: doSomething,
        icon: const Icon(Icons.menu),
       ),
       backgroundColor: const Color.fromARGB(0, 216, 196, 241),
       title: const Text("Katze"),
       actions: [
        IconButton(
          icon: Icon(isDarkMode ? Icons.light_mode: Icons.dark_mode),
          onPressed: onToggleTheme,
        )
       ]       
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 20),
            ClipOval(
              child: Image.asset(
                'assets/images/Garfield-Circle-Badge.webp',
                width: 140,
                height: 140,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 6),
            
            const Text(
              "Garfield",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(88.888),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.pets_outlined, size: 17, color: Colors.deepPurple),
                  SizedBox(width: 4),
                  Text(
                    "Garfield",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height:4),

            const Text(
              "Garfield's Mood",
              style: TextStyle(
                fontSize:12,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 18),

            //Mood selector
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: MoodSelector(),
            ),
            const SizedBox(height: 20),

            //character Blocks
            const Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Block(
                    "Kiki",
                    "assets/images/kiki.png",
                    colour: Colors.black,
                  ),
                  Block(
                    "Pink Panther",
                    "assets/images/Pink_Panther.png",
                    colour: Color.fromARGB(255, 230, 180, 197),
                  ),
                  Block(
                    "Gumball",
                    "assets/images/Gball.webp",
                    colour: Color.fromARGB(255, 244, 113, 25),
                  ),
                  Block(
                    "Tom",
                    "assets/images/Tom_Tom_and_Jerry.png",
                    colour: Colors.grey,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}