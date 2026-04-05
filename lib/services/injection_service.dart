import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import '../models/site_config.dart';

class InjectionService {
  final SiteConfig config;

  InjectionService(this.config);

  List<UserScript> get userScripts {
    final scripts = <UserScript>[];

    if (config.injectJsStart != null) {
      scripts.add(UserScript(
        source: config.injectJsStart!,
        injectionTime: UserScriptInjectionTime.AT_DOCUMENT_START,
      ));
    }

    if (config.injectJsEnd != null) {
      scripts.add(UserScript(
        source: config.injectJsEnd!,
        injectionTime: UserScriptInjectionTime.AT_DOCUMENT_END,
      ));
    }

    if (config.injectCss != null) {
      scripts.add(UserScript(
        source: _cssInjector(config.injectCss!),
        injectionTime: UserScriptInjectionTime.AT_DOCUMENT_END,
      ));
    }

    return scripts;
  }

  String _cssInjector(String css) => '''
(function() {
  var style = document.createElement('style');
  style.id = 'site-viewer-css';
  style.textContent = ${_escapeJs(css)};
  document.head.appendChild(style);
  new MutationObserver(function() {
    if (!document.getElementById('site-viewer-css')) {
      var s = document.createElement('style');
      s.id = 'site-viewer-css';
      s.textContent = style.textContent;
      document.head.appendChild(s);
    }
  }).observe(document.head, { childList: true });
})();
''';

  String _escapeJs(String s) {
    final escaped = s
        .replaceAll('\\', '\\\\')
        .replaceAll("'", "\\'")
        .replaceAll('`', '\\`')
        .replaceAll('\$', '\\\$')
        .replaceAll('\r', '\\r')
        .replaceAll('\n', '\\n')
        .replaceAll('\u2028', '\\u2028')
        .replaceAll('\u2029', '\\u2029');
    return "'$escaped'";
  }
}
