import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/widgets/nav_drawer.dart';

class MovieListing extends StatelessWidget {
  const MovieListing({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(appTitle, style: cinemaHeaderStyle),
        backgroundColor: cinemaSurface,
        iconTheme: const IconThemeData(color: cinemaBrand),
        elevation: 0,
      ),
      drawer: const NavDrawer(),
      body: Container(
          color: cinemaBrand,
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Text(
                "intersteller",
                style: TextStyle(fontSize: 32),
              ),
              Text("1st December 2026"),
              ElevatedButton(
                  onPressed: () {
                    print(" Add to order");
                  },
                  child: Text("Add to order"))
            ],
          )),
    );
  }
}
