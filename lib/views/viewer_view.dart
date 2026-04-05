import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import '../models/site_config.dart';
import '../services/injection_service.dart';

class ViewerView extends StatefulWidget {
  final SiteConfig config;

  const ViewerView({super.key, required this.config});

  @override
  State<ViewerView> createState() => _ViewerViewState();
}

class _ViewerViewState extends State<ViewerView> {
  late final InjectionService _injectionService;
  bool _isLoading = true;
  Color _backgroundColor = Colors.white;

  @override
  void initState() {
    super.initState();
    _injectionService = InjectionService(widget.config);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            InAppWebView(
              initialUrlRequest:
                  URLRequest(url: WebUri(widget.config.url)),
              initialUserScripts: UnmodifiableListView(
                _injectionService.userScripts,
              ),
              initialSettings: InAppWebViewSettings(
                javaScriptEnabled: true,
                clearCache: false,
                preferredContentMode: UserPreferredContentMode.MOBILE,
                useShouldOverrideUrlLoading: true,
                userAgent: widget.config.userAgent,
              ),
              onLoadStart: (controller, url) {
                setState(() => _isLoading = true);
              },
              onLoadStop: (controller, url) async {
                // Detect theme and sync background color
                await controller.evaluateJavascript(source: '''
(function() {
  function notifyTheme() {
    var dark = window.matchMedia("(prefers-color-scheme: dark)").matches;
    console.log("__THEME__:" + (dark ? "dark" : "light"));
  }
  notifyTheme();
  window.matchMedia("(prefers-color-scheme: dark)")
    .addEventListener("change", notifyTheme);
})();
''');
                setState(() => _isLoading = false);
              },
              onReceivedError: (controller, request, error) {
                setState(() => _isLoading = false);
              },
              onConsoleMessage: (controller, consoleMessage) {
                final msg = consoleMessage.message;
                if (msg.startsWith('__THEME__:')) {
                  final isDark = msg == '__THEME__:dark';
                  setState(() {
                    _backgroundColor =
                        isDark ? Colors.black : Colors.white;
                  });
                }
              },
              shouldOverrideUrlLoading:
                  (controller, navigationAction) async {
                final url =
                    navigationAction.request.url?.toString() ?? '';
                // Block configured URL patterns
                for (final pattern in widget.config.blockUrls) {
                  if (url.startsWith(pattern)) {
                    return NavigationActionPolicy.CANCEL;
                  }
                }
                if (url.startsWith('https://') ||
                    url.startsWith('http://')) {
                  return NavigationActionPolicy.ALLOW;
                }
                return NavigationActionPolicy.CANCEL;
              },
            ),
            if (_isLoading)
              const Center(child: CircularProgressIndicator()),
          ],
        ),
      ),
    );
  }
}
