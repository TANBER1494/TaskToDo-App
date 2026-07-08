import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart'; // تمت الإضافة

import 'firebase_options.dart'; // الملف الذي تم توليده تلقائياً
import 'providers/add_task_provider.dart';
import 'providers/list_provider.dart';
import 'providers/task_provider.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';
import 'providers/auth_provider.dart';
import 'screens/auth_wrapper.dart';
import 'providers/sync_provider.dart';
import 'providers/theme_provider.dart';

void main() async {
  // هذا السطر ضروري جداً قبل أي استدعاء لخدمات قادمة من النظام
  WidgetsFlutterBinding.ensureInitialized();

  // تهيئة فايربيز باستخدام الإعدادات المولدة
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const TaskTodoApp());
}

class TaskTodoApp extends StatelessWidget {
  const TaskTodoApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<TaskProvider>(
          create: (_) => TaskProvider()..fetchTasks(),
        ),
        ChangeNotifierProvider<ListProvider>(
          create: (_) => ListProvider()..fetchLists(),
        ),
        ChangeNotifierProvider<AddTaskProvider>(
          create: (_) => AddTaskProvider(),
        ),
        ChangeNotifierProvider<AuthProvider>(create: (_) => AuthProvider()),
        ChangeNotifierProvider<SyncProvider>(create: (_) => SyncProvider()),
        // تمت إضافة مزود الثيمات هنا
        ChangeNotifierProvider<ThemeProvider>(create: (_) => ThemeProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Task To-Do App',

            theme: AppTheme.lightTheme,

            darkTheme: ThemeData.dark().copyWith(
              scaffoldBackgroundColor: const Color(0xFF121212),
              appBarTheme: const AppBarTheme(
                backgroundColor: Color(0xFF1E1E1E),
              ),
            ),

            themeMode: themeProvider.isDarkMode
                ? ThemeMode.dark
                : ThemeMode.light,

            home: const AuthWrapper(),
          );
        },
      ),
    );
  }
}
