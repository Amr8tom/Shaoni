import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../../common/widgets/appbar/header_app_bar.dart';
import '../../../core/constants/api_constants.dart';
import '../../../generated/l10n.dart';

class TermsConditionsScreen extends StatefulWidget {
  const TermsConditionsScreen({super.key});

  @override
  State<TermsConditionsScreen> createState() => _TermsConditionsScreenState();
}

class _TermsConditionsScreenState extends State<TermsConditionsScreen> {
  late WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..loadRequest(Uri.parse(URL.privacyPolicy));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DHeaderAppBar(
        title: S.current.privacyPolicy,
        showBackButton: true,
      ),
      body: WebViewWidget(
        controller: _controller, // Assign the controller to WebViewWidget
      ),
    );
  }
}
