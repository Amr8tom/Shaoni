import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shaoni/core/extensions/navigation_extension.dart';
import 'package:shaoni/features/auth/presentation/controller/login/login_cubit.dart';

import '../../../../core/constants/colors.dart';
import '../../../../core/routing/route_names.dart';
import '../../../../core/service_locator/service_locator.dart';
import '../../../../generated/l10n.dart';
import '../widgets/common/auth_page_layout.dart';
import '../widgets/login/login_form.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => serviceLocator<LoginCubit>(),
      child: BlocListener<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state.status.isLoggedIn) {
            context.pushNamed(DRoutesName.otpRoute);
          }
          if (state.status.isError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(S.current.authenticationError),
                backgroundColor: ColorRes.error2.withValues(alpha: 0.5),
                duration: const Duration(seconds: 3),
              ),
            );
          }
        },
        child: AuthPageLayout(
          title: S.current.authWelcomeBack,
          subtitle: S.current.authLoginSubtitle,
          children: const [LoginForm()],
        ),
      ),
    );
  }
}
