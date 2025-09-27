import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'atom_pay_helper.dart';

class AtomPayWebView extends StatefulWidget {
  final String mode;
  final String payDetails;
  final String responseHashKey;
  final String responseDecryptionKey;
  final WebViewController webViewController;

  AtomPayWebView({
    required this.mode,
    required this.payDetails,
    required this.responseHashKey,
    required this.responseDecryptionKey,
    required this.webViewController,
  });

  @override
  _AtomPayWebViewState createState() => _AtomPayWebViewState();
}

class _AtomPayWebViewState extends State<AtomPayWebView> {
  late InAppWebViewController _webViewController;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () => _handleBackButtonAction(context),
      child: Scaffold(
        body: SafeArea(
          child: InAppWebView(
            initialOptions: InAppWebViewGroupOptions(
              crossPlatform:
                  InAppWebViewOptions(useShouldOverrideUrlLoading: true),
            ),
            onWebViewCreated: (InAppWebViewController controller) {
              _webViewController = controller;
              _loadHtmlFromAssets();
            },
            shouldOverrideUrlLoading: (controller, navigationAction) async {
              var uri = navigationAction.request.url!;
              if (["upi"].contains(uri.scheme)) {
                return NavigationActionPolicy.CANCEL;
              }
              return NavigationActionPolicy.ALLOW;
            },
            onLoadStop: (controller, url) async {
              if (url.toString().contains("AIPAYLocalFile")) {
                await _webViewController.evaluateJavascript(
                    source: "openPay('${widget.payDetails}')");
              }

              if (url.toString().contains('/mobilesdk/param')) {
                final String response =
                    await _webViewController.evaluateJavascript(
                        source:
                            "document.getElementsByTagName('h5')[0].innerHTML");
                _handlePaymentResponse(response);
              }
            },
          ),
        ),
      ),
    );
  }

  Future<void> _loadHtmlFromAssets() async {
    String fileHtml = await rootBundle.loadString(widget.mode == 'uat'
        ? 'assets/aipay_uat.html'
        : 'assets/aipay_prod.html');
    await _webViewController.loadUrl(
        urlRequest: URLRequest(
            url: Uri.dataFromString(fileHtml,
                mimeType: 'text/html', encoding: Encoding.getByName('utf-8'))));
  }

  Future<void> _handlePaymentResponse(String response) async {
    if (response.trim().contains("cancelTransaction")) {
      _closeWebView("Transaction Cancelled");
    } else {
      final split = response.trim().split('|');
      final splitTwo = split[1].split('=');
      const platform = MethodChannel('flutter.dev/NDPSAESLibrary');

      try {
        final String result = await platform.invokeMethod('NDPSAESInit', {
          'AES_Method': 'decrypt',
          'text': splitTwo[1],
          'encKey': widget.responseDecryptionKey
        });
        var respJsonStr = result.toString();
        Map<String, dynamic> jsonInput = jsonDecode(respJsonStr);

        bool isValidSignature =
            validateSignature(jsonInput, widget.responseHashKey);

        if (isValidSignature) {
          if (jsonInput["payInstrument"]["responseDetails"]["statusCode"] ==
                  'OTS0000' ||
              jsonInput["payInstrument"]["responseDetails"]["statusCode"] ==
                  'OTS0551') {
            _closeWebView("Transaction Success");
          } else {
            _closeWebView("Transaction Failed");
          }
        } else {
          _closeWebView("Transaction Failed: Signature Mismatch");
        }
      } on PlatformException catch (e) {
        _closeWebView("Transaction Failed: ${e.message}");
      }
    }
  }

  void _closeWebView(String message) {
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<bool> _handleBackButtonAction(BuildContext context) async {
    bool? shouldExit = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Do you want to exit the payment?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('No'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Yes'),
          ),
        ],
      ),
    );

    if (shouldExit == true) {
      _closeWebView("Transaction cancelled");
      return true;
    }
    return false;
  }
}
