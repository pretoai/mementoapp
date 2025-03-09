import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/auth_provider.dart';
import '../providers/onboarding_provider.dart';
import '../../data/models/story_model.dart';
import '../../presentation/screens/splash/splash_screen.dart';
import '../../presentation/screens/onboarding/onboarding_screen.dart';
import '../../presentation/screens/auth/sign_in_screen.dart';
import '../../presentation/screens/auth/sign_up_screen.dart';
import '../../presentation/screens/auth/forgot_password_screen.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/story/create_story_screen.dart';
import '../../presentation/screens/story/story_view_screen.dart';
import '../../presentation/screens/story/edit_story_screen.dart';
import '../../presentation/screens/profile/profile_screen.dart';
import '../../presentation/screens/profile/edit_profile_screen.dart';
import '../../presentation/screens/settings/settings_screen.dart';
import '../../presentation/screens/settings/notifications_settings_screen.dart';
import '../../presentation/screens/help/help_screen.dart';
import '../../presentation/screens/about/about_screen.dart';
import '../../presentation/screens/settings/web_view_screen.dart';
import '../../presentation/screens/debug/ai_test_screen.dart';

class AppRouter {
  // Route constants
  static const String home = '/home';
  static const String createStory = '/create-story';
  static const String profile = '/profile';

  static final routerProvider = Provider<GoRouter>((ref) {
    final authState = ref.watch(authStateProvider);
    final isOnboarded = ref.watch(onboardingCompletedProvider);

    return GoRouter(
      initialLocation: '/',
      redirect: (context, state) {
        // Don't redirect while loading auth state
        if (authState.isLoading) return null;

        final isAuthenticated = authState.value != null;
        final isSplash = state.matchedLocation == '/';
        final isOnboardingRoute = state.matchedLocation == '/onboarding';
        final isAuthRoute = state.matchedLocation.startsWith('/sign-');

        // Always allow splash screen on first load
        if (isSplash) return null;

        // Handle onboarding flow first
        if (!isOnboarded) {
          // If not on onboarding screen, go there
          return isOnboardingRoute ? null : '/onboarding';
        }

        // Onboarding is completed at this point
        if (isOnboardingRoute) {
          // If authenticated, go home, otherwise go to sign in
          return isAuthenticated ? '/home' : '/sign-in';
        }

        // Handle authentication flow
        if (!isAuthenticated) {
          // Allow auth routes when not authenticated
          return isAuthRoute ? null : '/sign-in';
        }

        // User is authenticated at this point
        if (isAuthRoute) {
          // Don't allow auth routes when authenticated
          return '/home';
        }

        // Allow all other routes
        return null;
      },
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const SplashScreen(),
        ),
        GoRoute(
          path: '/onboarding',
          builder: (context, state) => const OnboardingScreen(),
        ),
        GoRoute(
          path: '/sign-in',
          builder: (context, state) => const SignInScreen(),
        ),
        GoRoute(
          path: '/sign-up',
          builder: (context, state) => const SignUpScreen(),
        ),
        GoRoute(
          path: '/forgot-password',
          builder: (context, state) => const ForgotPasswordScreen(),
        ),
        ShellRoute(
          builder: (context, state, child) =>
              ScaffoldWithBottomNav(child: child),
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const HomeScreen(),
            ),
            GoRoute(
              path: '/create-story',
              builder: (context, state) => const CreateStoryScreen(),
            ),
            GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
        // Other routes that don't need bottom navigation
        GoRoute(
          path: '/story/:id',
          builder: (context, state) => StoryViewScreen(
            storyId: state.pathParameters['id']!,
            localStory: state.extra as Story?,
          ),
        ),
        GoRoute(
          path: '/story/:id/edit',
          builder: (context, state) => EditStoryScreen(
            storyId: state.pathParameters['id']!,
          ),
        ),
        GoRoute(
          path: '/edit-profile',
          builder: (context, state) => const EditProfileScreen(),
        ),
        GoRoute(
          path: '/settings',
          builder: (context, state) => const SettingsScreen(),
        ),
        GoRoute(
          path: '/settings/notifications',
          builder: (context, state) => const NotificationsSettingsScreen(),
        ),
        GoRoute(
          path: '/help',
          builder: (context, state) => const HelpScreen(),
        ),
        GoRoute(
          path: '/about',
          builder: (context, state) => const AboutScreen(),
        ),
        GoRoute(
          path: '/webview',
          builder: (context, state) {
            final Map<String, String> params =
                state.extra as Map<String, String>;
            return WebViewScreen(
              title: params['title']!,
              url: params['url']!,
            );
          },
        ),
        // Add AI test screen route
        GoRoute(
          path: '/debug/ai-test',
          builder: (context, state) => const AITestScreen(),
        ),
      ],
    );
  });
}

class ScaffoldWithBottomNav extends StatelessWidget {
  final Widget child;
  const ScaffoldWithBottomNav({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_circle_outline),
            selectedIcon: Icon(Icons.add_circle),
            label: 'Create',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        onDestinationSelected: (index) {
          switch (index) {
            case 0:
              context.go(AppRouter.home);
              break;
            case 1:
              context.go(AppRouter.createStory);
              break;
            case 2:
              context.go(AppRouter.profile);
              break;
          }
        },
        selectedIndex: _calculateSelectedIndex(context),
      ),
    );
  }

  int _calculateSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).matchedLocation;
    if (location.startsWith(AppRouter.home)) {
      return 0;
    }
    if (location.startsWith(AppRouter.createStory)) {
      return 1;
    }
    if (location.startsWith(AppRouter.profile)) {
      return 2;
    }
    return 0;
  }
}
