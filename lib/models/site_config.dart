import 'package:yaml/yaml.dart';

class SiteConfig {
  final String url;
  final String? userAgent;
  final String? injectJsStart;
  final String? injectJsEnd;
  final String? injectCss;
  final List<String> blockUrls;

  const SiteConfig({
    required this.url,
    this.userAgent,
    this.injectJsStart,
    this.injectJsEnd,
    this.injectCss,
    this.blockUrls = const [],
  });

  factory SiteConfig.fromYaml(String yamlString) {
    final doc = loadYaml(yamlString) as YamlMap?;
    if (doc == null) {
      return const SiteConfig(url: 'https://example.com');
    }

    return SiteConfig(
      url: doc['url'] as String? ?? 'https://example.com',
      userAgent: doc['user_agent'] as String?,
      injectJsStart: doc['inject_js_start'] as String?,
      injectJsEnd: doc['inject_js_end'] as String?,
      injectCss: doc['inject_css'] as String?,
      blockUrls: (doc['block_urls'] as YamlList?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
    );
  }
}
