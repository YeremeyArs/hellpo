import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../widgets/adaptive_button.dart';


class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final isAuthenticated = authProvider.isAuthenticated;

    return Scaffold(
      appBar: AppBar(
        title: Text('Главная'),
        actions: [
          if (isAuthenticated)
            IconButton(
              icon: Icon(Icons.logout),
              onPressed: () async {
                await authProvider.signOut();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Вы вышли из аккаунта')),
                );
              },
              tooltip: 'Выйти',
            )
          else
            IconButton(
              icon: Icon(Icons.login),
              onPressed: () {
                Navigator.pushNamed(context, '/auth');
              },
              tooltip: 'Войти',
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Добро пожаловать!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(
              isAuthenticated
                  ? 'Вы авторизованы. Вам доступен полный функционал.'
                  : 'Вы не авторизованы. Некоторые функции ограничены. Войдите или зарегистрируйтесь.',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 30),
            if (isAuthenticated) ...[
              AdaptiveButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/secret');
                },
                label: 'Перейти к секретному контенту',
                color: Colors.green,
              ),
              const SizedBox(height: 20),
              Text(
                '🔒 Только для авторизованных: вы можете просматривать и изменять защищённые данные.',
                style: TextStyle(fontSize: 14),
              ),
            ] else ...[
              Card(
                color: Colors.grey[100],
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Icon(Icons.lock, size: 48, color: Colors.grey[600]),
                      const SizedBox(height: 8),
                      Text(
                        'Для доступа к дополнительным функциям войдите в аккаунт',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 14),
                      ),
                      const SizedBox(height: 12),
                      AdaptiveButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/auth');
                        },
                        label: 'Войти',
                        color: Colors.blue,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}