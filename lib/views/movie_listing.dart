import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/widgets/nav_drawer.dart';

class MovieListing extends StatefulWidget {
  const MovieListing({super.key});

  @override
  State<MovieListing> createState() => _MovieListingState();
}

class _MovieListingState extends State<MovieListing> {
  int _ticketQuantity = 0;
  String _bookingMessage = "";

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
              DropdownMenu<int>(
                initialSelection: _ticketQuantity,
                onSelected: (int? value) {
                  if (value != null) {
                    _ticketQuantity = value;
                  }
                },
                dropdownMenuEntries: [
                  DropdownMenuEntry(value: 1, label: "1"),
                  DropdownMenuEntry(value: 2, label: "2"),
                  DropdownMenuEntry(value: 3, label: "3"),
                  DropdownMenuEntry(value: 4, label: "4"),
                  DropdownMenuEntry(value: 5, label: "5"),
                ],
              ),
              ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _bookingMessage = "Tickets Added";
                    });
                  },
                  child: Text("Add to order")),
              Text("$_bookingMessage you booked $_ticketQuantity tickets")
            ],
          )),
    );
  }
}
