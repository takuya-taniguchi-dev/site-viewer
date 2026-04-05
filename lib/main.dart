import 'package:flutter/material.dart';
import 'models/site_config.dart';
import 'services/config_service.dart';
import 'views/viewer_view.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const App());
}

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  SiteConfig? _config;

  @override
  void initState() {
    super.initState();
    _loadConfig();
  }

  Future<void> _loadConfig() async {
    final config = await ConfigService().load();
    setState(() => _config = config);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Site Viewer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: _config == null
          ? const Scaffold(
              body: Center(child: CircularProgressIndicator()))
          : ViewerView(config: _config!),
    );
  }
}
