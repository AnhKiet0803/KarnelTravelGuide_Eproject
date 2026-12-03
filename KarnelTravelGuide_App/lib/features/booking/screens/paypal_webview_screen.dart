import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../../app/theme.dart';

class PayPalWebViewScreen extends StatefulWidget {
  const PayPalWebViewScreen({super.key, required this.approvalUrl});

  final String approvalUrl;

  @override
  State<PayPalWebViewScreen> createState() => _PayPalWebViewScreenState();
}

class _PayPalWebViewScreenState extends State<PayPalWebViewScreen> {
  late final WebViewController _controller;
  int _progress = 0;
  bool _handled = false;
  String? _loadError;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (progress) {
            if (mounted) setState(() => _progress = progress);
          },
          onNavigationRequest: (request) {
            if (_checkCallbackUrl(request.url)) {
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
          onPageStarted: (url) {
            if (mounted && _loadError != null) {
              setState(() => _loadError = null);
            }
            _checkCallbackUrl(url);
          },
          onWebResourceError: (error) {
            // Ignore main-frame errors caused by intercepted localhost callback URL
            if (_handled) return;
            if (error.isForMainFrame == true && mounted) {
              setState(() => _loadError = error.description);
            }
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.approvalUrl));
  }

  bool _checkCallbackUrl(String url) {
    if (_handled) return true;
    final lower = url.toLowerCase();
    if (lower.contains('/payment/paypal/success')) {
      _handled = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) Navigator.of(context).pop(true);
      });
      return true;
    }
    if (lower.contains('/payment/paypal/cancel')) {
      _handled = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) Navigator.of(context).pop(false);
      });
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PayPal Checkout'),
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () {
            if (!_handled) {
              _handled = true;
              Navigator.of(context).pop(false);
            }
          },
        ),
      ),
      body: Column(
        children: [
          if (_progress < 100)
            LinearProgressIndicator(
              value: _progress / 100.0,
              color: AppColors.secondary,
              backgroundColor: AppColors.softSection,
            ),
          if (_loadError != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              color: AppColors.errorBg,
              child: Text(
                _loadError!,
                style: const TextStyle(color: AppColors.error, fontSize: 12.5),
              ),
            ),
          Expanded(
            child: WebViewWidget(controller: _controller),
          ),
        ],
      ),
    );
  }
}
