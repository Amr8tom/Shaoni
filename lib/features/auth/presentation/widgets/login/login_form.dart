import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shaoni/features/auth/presentation/controller/login/login_cubit.dart';

import '../../../../../common/widgets/dialogs/show_custom_pop_up.dart';
import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/validators.dart';
import '../../../../../generated/l10n.dart';
import '../common/auth_input_field.dart';
import '../common/auth_submit_button.dart';
import 'login_privacy_note.dart';

/// Username + password, forgot password and the login button.
class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.read<LoginCubit>();
    final isLoggingIn = context.select(
      (LoginCubit cubit) => cubit.state.status.isLoggingIn,
    );

    return Form(
      key: controller.loginFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AuthInputField(
            label: S.current.authUsernameLabel,
            controller: controller.nameController,
            validator: Validators.username,
            textInputAction: TextInputAction.next,
          ),
          const Sizer(height: 17),
          AuthInputField(
            label: S.current.authPasswordLabel,
            controller: controller.passwordController,
            validator: Validators.password,
            isPassword: true,
            textInputAction: TextInputAction.done,
          ),
          const Sizer(height: 17),

          /// Forgot password (same pop up as before)
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: GestureDetector(
              onTap: () => showOTPPopUp(
                context: context,
                email: 'amr8tom@gmail.com',
              ),
              child: Text(
                S.current.authForgotPassword,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: ColorRes.primary,
                      fontSize: AppSizes.iconSm * 0.875,
                    ),
              ),
            ),
          ),
          const Sizer(height: 15),
          AuthSubmitButton(
            label: S.current.authLoginButton,
            isLoading: isLoggingIn,
            onTap: controller.login,
          ),
          const Sizer(height: 16),

          /// Privacy policy (opens the terms screen)
          const LoginPrivacyNote(),
        ],
      ),
    );
  }
}
