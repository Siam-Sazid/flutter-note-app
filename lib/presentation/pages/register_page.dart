import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../providers/auth_provider.dart';
import '../../core/utils/app_colors.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/custom_button.dart';

class RegisterPage extends HookConsumerWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nameController = useTextEditingController();
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final authState = ref.watch(authControllerProvider);
    
    final nameLocalError = useState<String?>(null);
    final emailLocalError = useState<String?>(null);
    final passwordLocalError = useState<String?>(null);

    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              const Icon(Icons.note_alt, size: 100, color: Colors.blue),
              const SizedBox(height: 30),
              CustomTextField(
                controller: nameController,
                label: 'Name',
                errorText: nameLocalError.value,
              ),
              const SizedBox(height: 20),
              CustomTextField(
                controller: emailController,
                label: 'Email',
                errorText: emailLocalError.value,
              ),
              const SizedBox(height: 20),
              CustomTextField(
                controller: passwordController,
                label: 'Password',
                isPassword: true,
                errorText: passwordLocalError.value,
              ),
              const SizedBox(height: 30),
              CustomButton(
                text: 'Register',
                isLoading: authState.isLoading,
                onPressed: () async {
                  // Reset local errors
                  nameLocalError.value = null;
                  emailLocalError.value = null;
                  passwordLocalError.value = null;

                  bool hasError = false;
                  if (nameController.text.isEmpty) {
                    nameLocalError.value = 'Please enter name';
                    hasError = true;
                  }
                  if (emailController.text.isEmpty) {
                    emailLocalError.value = 'Please enter email';
                    hasError = true;
                  }
                  if (passwordController.text.isEmpty) {
                    passwordLocalError.value = 'Please enter password';
                    hasError = true;
                  }

                  if (!hasError) {
                    await ref.read(authControllerProvider.notifier).signUp(
                          emailController.text,
                          passwordController.text,
                          nameController.text,
                        );
                    if (ref.read(authControllerProvider).hasError) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(ref.read(authControllerProvider).error.toString())),
                      );
                    }
                  }
                },
              ),
              TextButton(
                onPressed: () => context.go('/login'),
                child: const Text('Already have an account? Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
