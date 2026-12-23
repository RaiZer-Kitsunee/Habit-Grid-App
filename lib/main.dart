import 'package:eccence/Screens/todayScreen.dart';
import 'package:eccence/theme.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Habit Grid App',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      home: const TodayScreen(),
    );
  }
}
