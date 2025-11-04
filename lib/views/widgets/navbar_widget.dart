import 'package:flutter/material.dart';
import 'package:flutter_app_1/data/notofiers.dart';

class NavbarWidget extends StatelessWidget {
  const NavbarWidget({super.key});


  @override
  Widget build(BuildContext context) {
    return  ValueListenableBuilder(
      valueListenable: selectedPageNotifier,
      builder: (context, selectedPage, child) {
        return NavigationBar(
          destinations: [
            NavigationDestination(icon: Icon(Icons.home), label: "Home"),
            NavigationDestination(
              icon: Icon(Icons.production_quantity_limits),
              label: "Cart",
            ),
          ],
          onDestinationSelected: (page) {
            selectedPageNotifier.value = page;
          },
          selectedIndex: selectedPage,
        );
      },
    );
  }
}
