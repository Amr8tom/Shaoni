import 'package:flutter/material.dart';

import '../../../generated/l10n.dart';
import '../../constants/colors.dart';

/// Shared form-submit validation used across every request form.
///
/// Validates the nearest ancestor [Form]; when something is invalid it scrolls
/// the **first** invalid field into view (so a required field the user scrolled
/// past is never missed) and shows a snackbar. Returns `true` only when the
/// whole form is valid, so callers submit exactly as before:
///
/// ```dart
/// if (validateAndScrollToError(context)) controller.submit();
/// ```
///
/// Pass [formKey] when the calling context may sit outside the [Form] (its
/// state is used directly); otherwise the nearest ancestor form is used.
///
/// Degrades gracefully: with no form found it returns `true`.
bool validateAndScrollToError(
  BuildContext context, {
  GlobalKey<FormState>? formKey,
  String? message,
}) {
  final form = formKey?.currentState ?? Form.maybeOf(context);
  if (form == null) return true;

  if (form.validate()) return true;

  _scrollToFirstError(form.context);

  final messenger = ScaffoldMessenger.maybeOf(context);
  messenger
    ?..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message ?? S.current.pleaseCompleteRequiredFields),
        backgroundColor: ColorRes.error.withValues(alpha: 0.9),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  return false;
}

/// Walks the form's element tree and brings the first errored [FormField] into
/// view. Element traversal follows widget order (top-to-bottom), so the first
/// match is the topmost invalid field.
void _scrollToFirstError(BuildContext formContext) {
  BuildContext? firstErrorContext;

  void visit(Element element) {
    if (firstErrorContext != null) return;
    if (element is StatefulElement && element.state is FormFieldState) {
      final state = element.state as FormFieldState;
      if (state.hasError) {
        firstErrorContext = state.context;
        return;
      }
    }
    element.visitChildren(visit);
  }

  (formContext as Element).visitChildren(visit);

  final target = firstErrorContext;
  if (target != null && target.mounted) {
    Scrollable.ensureVisible(
      target,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
      alignment: 0.15,
    );
  }
}
