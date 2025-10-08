import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent, // transparan
      statusBarIconBrightness: Brightness.dark, // atau .light sesuai UI
    ),
  );
  runApp(const SenseyCoffeeApp());
}

class SenseyCoffeeApp extends StatelessWidget {
  const SenseyCoffeeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Sensey Coffee",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
        useMaterial3: true,
      ),
      home: const CoffeeWebViewPage(
        initialUrl: "https://senseycoffe.site/user/index.php",
      ),
    );
  }
}

class CoffeeWebViewPage extends StatefulWidget {
  final String initialUrl;
  const CoffeeWebViewPage({super.key, required this.initialUrl});

  @override
  State<CoffeeWebViewPage> createState() => _CoffeeWebViewPageState();
}

class _CoffeeWebViewPageState extends State<CoffeeWebViewPage> {
  late final WebViewController _controller;
  double _progress = 0;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.transparent)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (progress) {
            setState(() => _progress = progress / 100.0);
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.initialUrl));
  }

  Future<void> _pullToRefresh() async {
    try {
      await _controller.reload();
    } catch (_) {}
  }

  Future<bool> _onWillPop() async {
    if (await _controller.canGoBack()) {
      await _controller.goBack();
      return false; // jangan keluar app
    }
    return true; // keluar app
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // HAPUS appBar: ...  (atau jangan tulis sama sekali)
      body: SafeArea(
        // biar tidak nabrak status bar
        child: WillPopScope(
          onWillPop: _onWillPop,
          child: Stack(
            children: [
              WebViewWidget(controller: _controller),
              if (_progress < 1.0)
                Align(
                  alignment: Alignment.topCenter,
                  child: LinearProgressIndicator(value: _progress),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
