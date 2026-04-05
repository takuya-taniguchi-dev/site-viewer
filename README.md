# Site Viewer

A configurable WebView browser for iOS and Android built with Flutter. Customize any website's appearance by injecting your own JavaScript and CSS through a simple YAML configuration file.

## Features

- Load any website in a native WebView
- Inject custom JavaScript at document start or end
- Inject custom CSS to modify page appearance
- Block specific URL patterns
- Set custom User-Agent string
- Cookie persistence (login state maintained across sessions)
- Automatic dark/light mode detection for status bar

## Quick Start

### 1. Clone and install dependencies

```bash
git clone https://github.com/takuya-taniguchi-dev/site-viewer.git
cd site-viewer
flutter pub get
```

### 2. Edit configuration

Edit `assets/site_config.yaml` to customize:

```yaml
# The URL to load when the app starts
url: "https://example.com"

# Custom User-Agent (optional)
# user_agent: "Mozilla/5.0 ..."

# JavaScript to inject after page load
inject_js_end: |
  console.log("Page loaded!");

# CSS to inject
inject_css: |
  .sidebar-ad {
    display: none !important;
  }

# URL patterns to block
block_urls:
  - "https://ads.example.com"
```

### 3. Run

```bash
# iOS Simulator / Android Emulator
flutter run

# Physical device (release mode)
flutter run --release
```

## Configuration Reference

| Key | Type | Description |
|-----|------|-------------|
| `url` | String | Initial URL to load (required) |
| `user_agent` | String | Custom User-Agent header (optional) |
| `inject_js_start` | String | JS injected before DOM is ready (optional) |
| `inject_js_end` | String | JS injected after page load (optional) |
| `inject_css` | String | CSS injected into the page (optional) |
| `block_urls` | List | URL prefixes to block (optional) |

## Use Cases

- Create a distraction-free reader for any website
- Remove ads, popups, or unwanted UI elements
- Build a focused view of a specific web service
- Customize the appearance of frequently visited sites

## Requirements

- Flutter 3.41+
- iOS 16+ / Android 5.0+ (API 21+)
- Xcode 26+ (iOS) / Android Studio (Android)

## Security Notice

This app allows loading arbitrary URLs and injecting custom JavaScript/CSS into web pages. Use responsibly and at your own risk. Do not use this tool to violate any website's terms of service.

## License

MIT
