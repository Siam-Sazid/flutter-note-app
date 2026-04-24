import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../providers/auth_provider.dart';
import '../../core/utils/app_colors.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/custom_button.dart';

class LoginPage extends HookConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final authState = ref.watch(authControllerProvider);
    
    final emailLocalError = useState<String?>(null);
    final passwordLocalError = useState<String?>(null);

    // Parse server-side error messages
    String? emailError = emailLocalError.value;
    String? passwordError = passwordLocalError.value;

    if (authState.hasError && emailError == null && passwordError == null) {
      final error = authState.error.toString().toLowerCase();
      if (error.contains('invalid login credentials')) {
        emailError = 'Invalid email or user does not exist';
        passwordError = 'Invalid password';
      } else if (error.contains('email not confirmed')) {
        emailError = 'Please confirm your email first';
      } else {
        emailError = 'An error occurred: ${authState.error}';
      }
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              const Icon(Icons.note_alt, size: 100, color: Colors.blue),
              const SizedBox(height: 40),
              CustomTextField(
                controller: emailController,
                label: 'Email',
                errorText: emailError,
              ),
              const SizedBox(height: 20),
              CustomTextField(
                controller: passwordController,
                label: 'Password',
                isPassword: true,
                errorText: passwordError,
              ),
              const SizedBox(height: 30),
              CustomButton(
                text: 'Login',
                isLoading: authState.isLoading,
                onPressed: () async {
                  // Reset local errors
                  emailLocalError.value = null;
                  passwordLocalError.value = null;

                  bool hasError = false;
                  if (emailController.text.isEmpty) {
                    emailLocalError.value = 'Please enter email';
                    hasError = true;
                  }
                  if (passwordController.text.isEmpty) {
                    passwordLocalError.value = 'Please enter password';
                    hasError = true;
                  }

                  if (!hasError) {
                    await ref.read(authControllerProvider.notifier).signIn(
                          emailController.text,
                          passwordController.text,
                        );
                  }
                },
              ),
              TextButton(
                onPressed: () => context.go('/register'),
                child: const Text('Don\'t have an account? Register'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
