import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shaoni/core/extensions/navigation_extension.dart';
import 'package:shaoni/features/auth/presentation/controller/login/login_cubit.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/routing/route_names.dart';
import '../../../../../core/utils/validators.dart';
import '../../../../../generated/l10n.dart';
import '../common/auth_input_field.dart';
import '../common/auth_submit_button.dart';

/// New password + confirm, then save (same API call as before).
/// [fromProfile] = logged in: go back to the profile instead of home.
class NewPasswordForm extends StatelessWidget {
  const NewPasswordForm({super.key, this.fromProfile = false});

  final bool fromProfile;

  @override
  Widget build(BuildContext context) {
    final controller = context.read<LoginCubit>();
    final isSaving = context.select(
      (LoginCubit cubit) => cubit.state.status.isChangePasswordLoading,
    );

    return BlocListener<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state.status.isChangePasswordSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.newPasswordMsg ?? '')),
          );
          if (fromProfile) {
            Navigator.of(context).pop();
            return;
          }
          context.pushNamedAndRemoveUntil(
            DRoutesName.navigationMenuRoute,
            predicate: (Route<dynamic> route) => false,
          );
        }
        if (state.status.isError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.loginErrorMassage ?? ''),
              backgroundColor: ColorRes.error2.withValues(alpha: 0.5),
            ),
          );
        }
      },
      child: Form(
        key: controller.passwordFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AuthInputField(
              label: S.current.authNewPasswordLabel,
              controller: controller.newPasswordController,
              validator: Validators.password,
              isPassword: true,
              textInputAction: TextInputAction.next,
            ),
            const Sizer(height: 17),
            AuthInputField(
              label: S.current.authConfirmPasswordLabel,
              controller: controller.confirmPasswordController,
              validator: (value) => Validators.confirmPassword(
                value,
                controller.newPasswordController.text,
              ),
              isPassword: true,
              textInputAction: TextInputAction.done,
            ),
            const Sizer(height: 51),
            AuthSubmitButton(
              label: S.current.authSaveButton,
              isLoading: isSaving,
              onTap: controller.changePassword,
            ),
          ],
        ),
      ),
    );
  }
}
