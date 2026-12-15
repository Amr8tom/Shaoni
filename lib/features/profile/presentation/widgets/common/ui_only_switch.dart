import 'package:flutter/material.dart';

import 'settings_switch.dart';

/// Switch that only changes on screen (no API / storage yet).
class UiOnlySwitch extends StatefulWidget {
  const UiOnlySwitch({super.key, this.initialValue = false});

  final bool initialValue;

  @override
  State<UiOnlySwitch> createState() => _UiOnlySwitchState();
}

class _UiOnlySwitchState extends State<UiOnlySwitch> {
  late bool _value = widget.initialValue;

  @override
  Widget build(BuildContext context) {
    return SettingsSwitch(
      value: _value,
      onChanged: (value) => setState(() => _value = value),
    );
  }
}
