
import 'package:go_router/go_router.dart';
import '../ui/onboarding/onboarding_screen.dart';
import '../ui/home/home_screen.dart';
import '../ui/explore/explore_screen.dart';
import '../ui/meal_detail/meal_detail_screen.dart';
import '../ui/favourites/favourites_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/onboarding',
  routes: [
    GoRoute(path: '/onboarding', builder: (_, s) => const OnboardingScreen()),
    GoRoute(path: '/home',       builder: (_, s) => HomeScreen()),        
    GoRoute(path: '/explore',    builder: (_, s) => const ExploreScreen()),
    GoRoute(path: '/favourites', builder: (_, s) => const FavouritesScreen()),
    GoRoute(
      path: '/meal/:id',
      builder: (_, state) => MealDetailScreen(mealId: state.pathParameters['id']!),
    ),
  ],
);