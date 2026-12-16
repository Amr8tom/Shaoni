import 'package:flutter/material.dart';
import 'package:shaoni/common/custom_ui.dart';
import 'package:shaoni/common/widgets/appbar/header_app_bar.dart';
import 'package:shaoni/generated/l10n.dart';

class NoDataScreen extends StatelessWidget {
  const NoDataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DHeaderAppBar(title: S.current.services, showBackButton: true),
      body: CustomUI.noData(),
    );
  }
}
