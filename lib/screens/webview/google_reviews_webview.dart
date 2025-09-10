import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../models/business.dart';

class GoogleReviewsWebView extends StatefulWidget {
  final Business business;

  const GoogleReviewsWebView({
    super.key,
    required this.business,
  });

  @override
  State<GoogleReviewsWebView> createState() => _GoogleReviewsWebViewState();
}

class _GoogleReviewsWebViewState extends State<GoogleReviewsWebView> {
  late final WebViewController _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeWebView();
  }

  void _initializeWebView() {
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {
            setState(() {
              _isLoading = true;
            });
          },
          onPageFinished: (String url) {
            setState(() {
              _isLoading = false;
            });
          },
          onWebResourceError: (WebResourceError error) {
            setState(() {
              _isLoading = false;
            });
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Error loading page: ${error.description}'),
                backgroundColor: Colors.red,
              ),
            );
          },
        ),
      )
      ..loadRequest(Uri.parse(_getGoogleReviewsUrl()));
  }

  String _getGoogleReviewsUrl() {
    final query = '${widget.business.name} ${widget.business.address}';
    final encodedQuery = Uri.encodeComponent(query);
    return 'https://www.google.com/search?q=$encodedQuery+reviews';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Google Reviews - ${widget.business.name}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              _controller.reload();
            },
          ),
          IconButton(
            icon: const Icon(Icons.open_in_browser),
            onPressed: () {
              _openInExternalBrowser();
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_isLoading)
            const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Loading Google Reviews...'),
                ],
              ),
            ),
        ],
      ),
    );
  }

  void _openInExternalBrowser() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Opening in external browser...'),
      ),
    );
  }
}
