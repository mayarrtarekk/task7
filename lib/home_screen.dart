import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  bool isDarkMode = false;
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {



    Color appBarColor = isDarkMode ? Colors.black : const Color(0xFF00897B);


    Color scaffoldBg = isDarkMode ? const Color(0xFF121212) : Colors.white;


    Color drawerHeaderColor =
    isDarkMode ? Colors.black : Colors.deepPurple[400]!;


    Color textColor = isDarkMode ? Colors.white : Colors.black;



    Color darkBtnBg = const Color(0xFF1A1230);
    Color darkBtnText = const Color(0xFFBB86FC);
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: scaffoldBg,
        appBar: AppBar(
          backgroundColor: appBarColor,
          title: const Text("Flutter Advanced UI",
              style: TextStyle(color: Colors.white)),
          iconTheme: const IconThemeData(color: Colors.white),
          bottom: const TabBar(
            indicatorColor: Colors.white,
            tabs: [
              Tab(
                  icon: Icon(Icons.touch_app, color: Colors.white),
                  text: "Pop-ups"),
              Tab(icon: Icon(Icons.info, color: Colors.white), text: "Info"),
            ],
          ),
        ),
        drawer: Drawer(
          backgroundColor: scaffoldBg,
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(top: 50, bottom: 20),
                color: drawerHeaderColor,
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.person,
                          color: isDarkMode ? Colors.green : Colors.grey,
                          size: 45),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Welcome User",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: Icon(Icons.home, color: textColor),
                title: Text("Home", style: TextStyle(color: textColor)),
                onTap: () => Navigator.pop(context),
              ),
              const Spacer(),
              SwitchListTile(
                title: Text("Dark Mode", style: TextStyle(color: textColor)),
                secondary: Icon(Icons.brightness_4, color: textColor),
                value: isDarkMode,
                onChanged: (value) {
                  setState(() {
                    isDarkMode = value;
                  });
                },
              ),
            ],
          ),
        ),

        body: currentIndex == 0
            ? TabBarView(
          children: [
            _buildPopUpsTab(scaffoldBg, mainTextColor: textColor),
            const Center(child: Text("Info Tab Content")),
          ],
        )
            : const Center(child: Text("Profile Screen", style: TextStyle(fontSize: 24))),

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: currentIndex,
          selectedItemColor:
          isDarkMode ? Colors.green : const Color(0xFF00897B),
          backgroundColor: isDarkMode ? Colors.black : Colors.white,
          unselectedItemColor: Colors.grey,
          onTap: (index) => setState(() => currentIndex = index),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          ],
        ),
      ),
    );
  }
  Widget _buildPopUpsTab(Color bgCol, {required Color mainTextColor}) {
    Color btnBg =
    isDarkMode ? const Color(0xFF1A1230) : const Color(0xFFF3E5F5);
    Color btnTextColor =
    isDarkMode ? const Color(0xFFBB86FC) : Colors.deepPurple;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _simpleBtn("Show SnackBar", Icons.chat_bubble_outline, btnBg,
              btnTextColor, () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text("This is a SnackBar!"),
                    backgroundColor:
                    isDarkMode ? Colors.teal : const Color(0xFF00897B),
                    action: SnackBarAction(
                        label: "UNDO", textColor: Colors.white, onPressed: () {}),
                  ),
                );
              }),
          const SizedBox(height: 15),
          _simpleBtn("Show AlertDialog", Icons.warning_amber_rounded, btnBg,
              btnTextColor, _showDialog),
          const SizedBox(height: 15),
          _simpleBtn("Show BottomSheet", Icons.upload_sharp, btnBg, btnTextColor,
              _showBottomSheet),
        ],
      ),
    );
  }


  Widget _simpleBtn(String text, IconData icon, Color bg, Color txt,
      VoidCallback onPressed) {
    return Container(
      width: 250,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 15),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: txt),
              const SizedBox(width: 10),
              Text(text,
                  style: TextStyle(color: txt, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }

  void _showDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: isDarkMode ? Colors.black : Colors.white,
        title: Text("Alert Dialog",
            style: TextStyle(color: isDarkMode ? Colors.white : Colors.black)),
        content: Text("Are you sure you want to proceed?",
            style: TextStyle(color: isDarkMode ? Colors.white : Colors.black)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text("Cancel")),
          Container(
            decoration: BoxDecoration(
                color: Colors.red, borderRadius: BorderRadius.circular(8)),
            child: TextButton(
              onPressed: () => Navigator.pop(ctx),
              child:
              const Text("Yes", style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
  void _showBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(

        color: isDarkMode ? const Color(0xFF1E1A2B) : Colors.white,
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Modal BottomSheet",
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: isDarkMode ? Colors.white : Colors.black)),
            const SizedBox(height: 10),
            Text(
                "This is a bottom sheet that blocks the rest of the screen until closed.",
                style: TextStyle(
                    color: isDarkMode ? Colors.white : Colors.black)),
            const SizedBox(height: 20),
            Center(
              child: TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text("Close",
                    style: TextStyle(
                        color: Colors.red, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}