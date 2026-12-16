import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shaoni/core/service_locator/service_locator.dart';

import '../../../../common/widgets/appbar/header_app_bar.dart';
import '../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/colors.dart';
import '../../../../generated/l10n.dart';
import '../controller/login/login_cubit.dart';
import '../widgets/common/auth_page_layout.dart';
import '../widgets/new_password/new_password_form.dart';

/// Set a new password.
/// - Logged out (after OTP): login style page (logo + language).
/// - From the profile (`{'fromProfile': true}`): normal inner screen with the
///   new header, and goes back to the profile after saving.
class NewPasswordScreen extends StatelessWidget {
  const NewPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final fromProfile = args?['fromProfile'] as bool? ?? false;

    return BlocProvider(
      create: (context) => serviceLocator<LoginCubit>(),
      child: fromProfile
          ? Scaffold(
              backgroundColor: ColorRes.white,
              appBar: DHeaderAppBar(
                title: S.current.changePasswordTitle,
                subtitle: S.current.changePasswordSubtitle,
                showBackButton: true,
                showNotification: false,
              ),
              body: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.screenPadding,
                ),
                child: const Column(
                  children: [
                    Sizer(height: 30),
                    NewPasswordForm(fromProfile: true),
                  ],
                ),
              ),
            )
          : AuthPageLayout(
              title: S.current.authNewPasswordTitle,
              subtitle: S.current.authNewPasswordSubtitle,
              children: const [NewPasswordForm()],
            ),
    );
  }
}
