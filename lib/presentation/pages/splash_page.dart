import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../providers/router_provider.dart';

class SplashPage extends HookConsumerWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    useEffect(() {
      Future.delayed(const Duration(seconds: 3), () async {
        final prefs = ref.read(sharedPreferencesProvider);
        await prefs.setBool('has_seen_splash', true);
        // Refresh the provider to trigger redirect
        ref.read(hasSeenSplashProvider.notifier).state = true;
      });
      return null;
    }, []);

    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.note_alt, size: 100, color: Colors.blue),
            SPOACING_H_20,
            Text(
              'Notes App',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}

const SPOACING_H_20 = SizedBox(height: 20);
