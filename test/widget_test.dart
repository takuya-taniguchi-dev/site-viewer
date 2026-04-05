import 'package:flutter_test/flutter_test.dart';
import 'package:site_viewer/models/site_config.dart';

void main() {
  test('SiteConfig parses YAML correctly', () {
    const yaml = '''
url: "https://example.com"
user_agent: "TestAgent"
inject_js_end: "console.log('hello')"
inject_css: ".ad { display: none; }"
block_urls:
  - "https://ads.example.com"
''';
    final config = SiteConfig.fromYaml(yaml);
    expect(config.url, 'https://example.com');
    expect(config.userAgent, 'TestAgent');
    expect(config.injectJsEnd, "console.log('hello')");
    expect(config.injectCss, '.ad { display: none; }');
    expect(config.blockUrls, ['https://ads.example.com']);
  });

  test('SiteConfig uses defaults for empty YAML', () {
    final config = SiteConfig.fromYaml('');
    expect(config.url, 'https://example.com');
    expect(config.userAgent, isNull);
    expect(config.blockUrls, isEmpty);
  });
}
