import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          SizedBox(
            height: 300,
            child: CircleAvatar(
              radius: 50,
              child: ClipOval(
                child: Image.asset(
                  "assets/icons/lnj_icon1.png",
                  fit: BoxFit.cover,
                  width: 100,
                  height: 100,
                ),
              ),
            ),
          ),
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: MenuGridItem(
                          text: "Profile",
                          icon: Icon(
                            Icons.person,
                            color: Colors.white,
                            size: 40,
                          ),
                          onTap: () => context.push('/profile'),
                        ),
                      ),
                      Expanded(
                        child: MenuGridItem(
                          text: "Concerts",
                          icon: Icon(
                            Icons.music_note,
                            color: Colors.white,
                            size: 40,
                          ),
                          onTap: () => context.push('/concerts'),
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: MenuGridItem(
                          text: "Store",
                          icon: Icon(
                            Icons.shopping_bag,
                            color: Colors.white,
                            size: 40,
                          ),
                          isReversed: true,
                          onTap: () => context.push('/store'),
                        ),
                      ),
                      Expanded(
                        child: MenuGridItem(
                          text: "???",
                          icon: Icon(Icons.help, color: Colors.white, size: 40),
                          isReversed: true,
                          onTap: () => context.push('/shosho'),
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: MenuGridItem(
                          text: "Projects",
                          onTap: () => context.push('/project'),

                          icon: Icon(Icons.work, color: Colors.white, size: 40),
                        ),
                      ),
                      Expanded(
                        child: MenuGridItem(
                          text: "Settings",
                          onTap: () => context.push('/settings'),

                          icon: Icon(
                            Icons.settings,
                            color: Colors.white,
                            size: 40,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Expanded(
          //   child: GridView(
          //     physics: const NeverScrollableScrollPhysics(),
          //     gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          //       crossAxisCount: 2,
          //       childAspectRatio: 1,
          //     ),
          //     children: [
          //       MenuGridItem(
          //         text: "Profile",
          //         icon: const Icon(Icons.person, color: Colors.white),
          //       ),
          //       MenuGridItem(
          //         text: "Concerts",
          //         icon: const Icon(Icons.music_note, color: Colors.white),
          //       ),
          //       MenuGridItem(
          //         text: "Shop",
          //         icon: const Icon(Icons.shopping_bag, color: Colors.white),
          //         isReversed: true,
          //       ),
          //       MenuGridItem(
          //         text: "???",
          //         icon: const Icon(Icons.help, color: Colors.white),
          //         isReversed: true,
          //       ),
          //       MenuGridItem(
          //         text: "Projects",
          //         icon: const Icon(Icons.work, color: Colors.white),
          //       ),
          //       MenuGridItem(
          //         text: "Settings",
          //         icon: const Icon(Icons.settings, color: Colors.white),
          //       ),
          //     ],
          //   ),
          // ),
        ],
      ),
    );
  }
}

class MenuGridItem extends StatelessWidget {
  final String text;
  final Widget icon;
  final bool isReversed;
  final void Function() onTap;
  const MenuGridItem({
    required this.text,
    required this.icon,
    required this.onTap,
    this.isReversed = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final colors = isReversed
        ? [const Color.fromARGB(255, 46, 40, 40), Colors.black]
        : [Colors.black, const Color.fromARGB(255, 46, 40, 40)];

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          // borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: colors,
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Column(
            children: [
              icon,
              Text(
                text,
                style: GoogleFonts.pressStart2p(
                  color: Colors.yellow,
                  fontSize: 20,
                  // decorationStyle: TextDecorationStyle
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

      // child: Stack(
      //   children: [
      //     Align(
      //       alignment: iconOnTop ? Alignment.topCenter : Alignment.bottomCenter,
      //       child: Padding(padding: const EdgeInsets.all(32), child: icon),
      //     ),
      //     Align(
      //       alignment: iconOnTop ? Alignment.bottomCenter : Alignment.topCenter,
      //       child: Padding(
      //         padding: const EdgeInsets.all(32),
      //         child: Text(text, style: const TextStyle(color: Colors.white)),
      //       ),
      //     ),
      //   ],
      // ),