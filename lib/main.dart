import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Entry point of the application.
/// Wraps the app with ChangeNotifierProvider so the theme
/// can be accessed throughout the application.
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeModel(),
      child: const StateManagementActivity(),
    ),
  );
}

/// Stores the application's theme state.
/// Uses ChangeNotifier so widgets can rebuild when the theme changes.
class ThemeModel extends ChangeNotifier {
  bool _isDark = false;

  /// Returns the current theme mode.
  bool get isDark => _isDark;

  /// Switches between light and dark themes.
  void toggleTheme() {
    _isDark = !_isDark;
    notifyListeners();
  }
}

/// Root widget of the application.
/// Listens to ThemeModel to update the app theme.
class StateManagementActivity extends StatelessWidget {
  const StateManagementActivity({super.key});

  @override
  Widget build(BuildContext context) {
    final themeModel = Provider.of<ThemeModel>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: themeModel.isDark ? ThemeData.dark() : ThemeData.light(),
      home: const MyHomePage(),
    );
  }
}

/// Home page of the application.
/// Uses StatefulWidget because the counter changes using setState().
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

/// Manages the counter state.
class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  /// Increments the counter using ephemeral state.
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeModel = Provider.of<ThemeModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("State Management Activity"),
        actions: [
          Switch(
            value: themeModel.isDark,
            onChanged: (_) {
              themeModel.toggleTheme();
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "You have pushed the button this many times:",
            ),
            Text(
              "$_counter",
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        child: const Icon(Icons.add),
      ),
    );
  }
}