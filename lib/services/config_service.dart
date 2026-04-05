import 'package:flutter/services.dart';
import '../models/site_config.dart';

class ConfigService {
  Future<SiteConfig> load() async {
    final yamlString = await rootBundle.loadString('assets/site_config.yaml');
    return SiteConfig.fromYaml(yamlString);
  }
}
