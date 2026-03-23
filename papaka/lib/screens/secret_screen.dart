import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../widgets/adaptive_button.dart';

class SecretScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final isAuthenticated = authProvider.isAuthenticated;

    return Scaffold(
      appBar: AppBar(title: Text('Секретный контент')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: isAuthenticated
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.lock_open, size: 80, color: Colors.green),
                    const SizedBox(height: 20),
                    Text(
                      'Поздравляем! Вы авторизованы и видите секретный контент.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 40),
                    AdaptiveButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      label: 'Вернуться на главную',
                      color: Colors.blue,
                    ),
                  ],
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.lock, size: 80, color: Colors.red),
                    const SizedBox(height: 20),
                    Text(
                      'Доступ запрещён. Требуется авторизация.',
                      style: TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Пожалуйста, войдите в аккаунт, чтобы увидеть этот раздел.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 30),
                    AdaptiveButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/auth');
                      },
                      label: 'Войти',
                      color: Colors.blue,
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text('Вернуться на главную'),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}