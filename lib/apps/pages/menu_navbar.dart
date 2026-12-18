import 'package:flutterdemo/apps/models/places_models.dart';
import 'package:flutterdemo/apps/pages/home_pages.dart';
import 'package:flutterdemo/apps/pages/profile_page.dart';
import 'package:flutterdemo/apps/pages/saved_pages.dart';
import 'package:flutterdemo/apps/themes/colors.dart';
import 'package:material_ui/material_ui.dart';

class MenuNavbar extends StatefulWidget {
  const MenuNavbar({super.key});

  @override
  State<MenuNavbar> createState() => _MenuNavbarState();
}

class _MenuNavbarState extends State<MenuNavbar> {
  int _selectedIndex = 0;
  final Set<int> _savedPlaceIds = <int>{};

  List<PlacesModels> get _savedPlaces =>
      places.where((place) => _savedPlaceIds.contains(place.id)).toList();

  void _toggleSaved(PlacesModels place) {
    setState(() {
      if (!_savedPlaceIds.add(place.id)) {
        _savedPlaceIds.remove(place.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePages(
        savedPlaceIds: _savedPlaceIds,
        onToggleSaved: _toggleSaved,
      ),
      SavedPages(
        savedPlaces: _savedPlaces,
        onToggleSaved: _toggleSaved,
      ),
      const ProfilePage(),
    ];

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        indicatorColor: kPrimary.withValues(alpha: 0.14),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore_rounded),
            label: 'Jelajah',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border_rounded),
            selectedIcon: Icon(Icons.favorite_rounded),
            label: 'Tersimpan',
          ),
          NavigationDestination(
            icon: Icon(Icons.account_circle_outlined),
            selectedIcon: Icon(Icons.account_circle_rounded),
            label: 'Profil',
          ),
        ],
        onDestinationSelected: (index) =>
            setState(() => _selectedIndex = index),
      ),
    );
  }
}
