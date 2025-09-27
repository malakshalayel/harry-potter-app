import 'package:flutter/material.dart';
import 'package:harry_potter/features/books/presentation/screens/book_screen.dart';
import 'package:harry_potter/features/characters/presentation/screens/character_screen.dart';

class BaseScreen extends StatefulWidget {
  BaseScreen({super.key});

  @override
  State<BaseScreen> createState() => _BaseScreenState();
}

class _BaseScreenState extends State<BaseScreen> {
  List<Widget> pages = [
    BookScreen(),
    CharacterScreen(),
    Text('House Screen Placeholder'),
    Text('Spell Screen Placeholder'),
    // CharacterScreen(),
    // HouseScreen(),
    // SpellScreen(),
  ];

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final titles = [
      'Harry Potter Books',
      'Harry Potter Characters',
      'Harry Potter Houses',
      'Harry Potter Spells',
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(titles[currentIndex]),
      ),
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Theme.of(context).colorScheme.surface,
              Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.25),
            ],
          ),
        ),
        child: SafeArea(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            child: KeyedSubtree(
              key: ValueKey<int>(currentIndex),
              child: pages[currentIndex],
            ),
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (value) {
          setState(() => currentIndex = value);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.book_outlined),
            selectedIcon: Icon(Icons.book),
            label: 'Books',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Characters',
          ),
          NavigationDestination(
            icon: Icon(Icons.house_outlined),
            selectedIcon: Icon(Icons.house),
            label: 'Houses',
          ),
          NavigationDestination(
            icon: Icon(Icons.spellcheck_outlined),
            selectedIcon: Icon(Icons.spellcheck),
            label: 'Spells',
          ),
        ],
      ),
    );
  }
}
