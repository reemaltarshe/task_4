import 'package:flutter/material.dart';

class MyCustomDrawer extends StatelessWidget {
  const MyCustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      elevation: 0,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.indigo
            ),
              child:Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: AssetImage("assets/avatar.png"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),
              Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                        children: [
                          Text("Username",
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,fontSize: 20),
                          ),
                          Text("Admin",
                              style: const TextStyle(
                                  fontSize: 17))
                        ],
                      )
                ],
              ),
          ),
          ListTile(leading: Icon(Icons.home), title: Text("Home"),),
          ListTile(leading: Icon(Icons.shopping_bag_outlined), title: Text("Order"),),
          ListTile(leading: Icon(Icons.person), title: Text("Customer"),),
          ListTile(leading: Icon(Icons.settings), title: Text("Setting"),),
          ListTile(leading: Icon(Icons.info), title: Text("About"),),

        ],
      ),
    );
  }
}


