import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';
import 'package:flutter/services.dart'; // Added for MethodChannel error handling

class WebViewScreen extends StatefulWidget {
  final String url;
  final String? title;

  const WebViewScreen({Key? key, required this.url, this.title}) : super(key: key);

  @override
  _WebViewScreenState createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  late final WebViewController _controller;
  final RefreshController _refreshController = RefreshController(initialRefresh: false);
  bool _isLoading = true;
  bool _hasError = false;
  String _errorMessage = '';
  double _progress = 0;

  @override
  void initState() {
    super.initState();
    _initializeWebView();
  }

  void _initializeWebView() async {
    try {
      // Create platform-specific parameters
      late final PlatformWebViewControllerCreationParams params;

      if (WebViewPlatform.instance is WebKitWebViewPlatform) {
        params = WebKitWebViewControllerCreationParams(
          allowsInlineMediaPlayback: true,
          mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{},
        );
      } else {
        params = const PlatformWebViewControllerCreationParams();
      }

      // Initialize WebViewController
      final WebViewController controller = WebViewController.fromPlatformCreationParams(params);

      // Android-specific setup
      if (controller.platform is AndroidWebViewController) {
        final androidController = controller.platform as AndroidWebViewController;
        await androidController.setMediaPlaybackRequiresUserGesture(false);
        await androidController.setOnPlatformPermissionRequest((request) async {
          try {
            request.grant();
          } catch (e) {
            debugPrint('Permission request error: $e');
            setState(() {
              _hasError = true;
              _errorMessage = 'Permission error: $e';
            });
          }
        });
      }

      // Configure WebViewController
      await controller
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setBackgroundColor(const Color(0xFFFFFFFF))
        ..setNavigationDelegate(
          NavigationDelegate(
            onProgress: (int progress) {
              setState(() {
                _progress = progress / 100;
              });
            },
            onPageStarted: (String url) {
              debugPrint('Page started: $url');
              setState(() {
                _isLoading = true;
                _hasError = false;
                _progress = 0;
              });
            },
            onPageFinished: (String url) {
              debugPrint('Page finished: $url');
              setState(() {
                _isLoading = false;
                _progress = 1;
              });
            },
            onWebResourceError: (WebResourceError error) {
              debugPrint('Web resource error: ${error.description}');
              setState(() {
                _isLoading = false;
                _hasError = true;
                _errorMessage = error.description;
                _progress = 0;
              });
            },
            onNavigationRequest: (NavigationRequest request) {
              debugPrint('Navigation request: ${request.url}');
              return NavigationDecision.navigate;
            },
          ),
        );

      // Load the URL
      try {
        await controller.loadRequest(Uri.parse(widget.url));
      } catch (e) {
        debugPrint('URL load error: $e');
        setState(() {
          _hasError = true;
          _isLoading = false;
          _errorMessage = 'Failed to load URL: $e';
        });
      }

      _controller = controller;
    } catch (e, stackTrace) {
      debugPrint('WebView initialization error: $e\n$stackTrace');
      setState(() {
        _hasError = true;
        _isLoading = false;
        _errorMessage = 'WebView initialization failed: $e';
      });
    }
  }

  void _onRefresh() async {
    try {
      await _controller.reload();
      _refreshController.refreshCompleted();
    } catch (e) {
      debugPrint('Refresh error: $e');
      _refreshController.refreshFailed();
      setState(() {
        _hasError = true;
        _errorMessage = 'Refresh failed: $e';
      });
    }
  }

  Future<bool> _onWillPop() async {
    try {
      if (await _controller.canGoBack()) {
        await _controller.goBack();
        return false;
      }
    } catch (e) {
      debugPrint('Back navigation error: $e');
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.title ?? 'WebView'),
          elevation: 2,
          shadowColor: Colors.grey.withOpacity(0.3),
          actions: [
            IconButton(
              icon: const Icon(Icons.arrow_back_ios),
              onPressed: () async {
                try {
                  if (await _controller.canGoBack()) {
                    await _controller.goBack();
                  }
                } catch (e) {
                  debugPrint('Go back error: $e');
                }
              },
              tooltip: 'Go Back',
            ),
            IconButton(
              icon: const Icon(Icons.arrow_forward_ios),
              onPressed: () async {
                try {
                  if (await _controller.canGoForward()) {
                    await _controller.goForward();
                  }
                } catch (e) {
                  debugPrint('Go forward error: $e');
                }
              },
              tooltip: 'Go Forward',
            ),
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: _onRefresh,
              tooltip: 'Reload',
            ),
          ],
        ),
        body: Stack(
          children: [
            if (!_hasError)
              SmartRefresher(
                controller: _refreshController,
                onRefresh: _onRefresh,
                enablePullDown: true,
                header: const WaterDropHeader(),
                child: WebViewWidget(controller: _controller),
              ),
            if (_progress < 1.0 && !_hasError)
              LinearProgressIndicator(
                value: _progress,
                backgroundColor: Colors.transparent,
                color: Theme.of(context).primaryColor,
                minHeight: 2,
              ),
            if (_isLoading && _progress == 0 && !_hasError)
              Center(
                child: LoadingAnimationWidget.staggeredDotsWave(
                  color: Theme.of(context).primaryColor,
                  size: 50,
                ),
              ),
            if (_hasError)
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline, color: Colors.red, size: 50),
                    const SizedBox(height: 16),
                    Text(
                      'Failed to load the page',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _errorMessage.isNotEmpty
                          ? _errorMessage
                          : 'An unknown error occurred',
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _hasError = false;
                          _isLoading = true;
                        });
                        _initializeWebView();
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}