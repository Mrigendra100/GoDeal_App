import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../widgets/bottom_nav_bar.dart';

class HomePage extends ConsumerWidget {
  final Widget child;

  const HomePage({super.key, required this.child});

  int _getCurrentIndex(String location) {
    if (location.startsWith('/discover')) return 0;
    if (location.startsWith('/interests')) return 1;
    if (location.startsWith('/sell')) return 2;
    if (location.startsWith('/my-listings')) return 3;
    if (location.startsWith('/profile')) return 4;
    return 0;
  }

  void _onTap(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.go('/discover');
        break;
      case 1:
        context.go('/interests');
        break;
      case 2:
        context.go('/sell');
        break;
      case 3:
        context.go('/my-listings');
        break;
      case 4:
        context.go('/profile');
        break;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final location = GoRouterState.of(context).matchedLocation;

    return Scaffold(
      body: child,
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _getCurrentIndex(location),
        onTap: (index) => _onTap(context, index),
      ),
    );
  }
}
