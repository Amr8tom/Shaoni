import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shaoni/features/human_resources/presentation/complaint_request/widgets/complaint_request_data_widget.dart';
import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../common/widgets/dialogs/custom_dialog_img_title_des.dart';
import '../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/asset_resources.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/extensions/navigation_extension.dart';
import '../../../../core/routing/route_names.dart';
import '../../../../core/service_locator/service_locator.dart';
import '../../../../generated/l10n.dart';
import '../controller/complaint_request/complaint_request_cubit.dart';
import '../widgets/general_request_templates/applicant_data_widget.dart';
import '../widgets/general_request_templates/create_delete_buttons.dart';
import '../widgets/general_request_templates/date_data_widget.dart';
import '../widgets/general_request_templates/file_upload_widget.dart';

class CreateComplaintRequestScreen extends StatelessWidget {
  const CreateComplaintRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => serviceLocator<ComplaintRequestCubit>(),
      child: Scaffold(
        appBar: DAppBar(
          title: S.current.complaintRequest,
          showMenu: false,
          showBackArrow: true,
        ),
        backgroundColor: ColorRes.grey6,
        body: Builder(
          builder: (context) {
            final controller = context.read<ComplaintRequestCubit>();
            return BlocConsumer<ComplaintRequestCubit, ComplaintRequestState>(
              listener: (context, state) {
                if (state.isError ||
                    state.isCreateRequestError ||
                    state.isTypesError ||
                    state.isReasonsError) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.errorMessage ?? S.current.error),
                      backgroundColor: ColorRes.error.withValues(alpha: 0.5),
                    ),
                  );
                }

                if (state.isCreateRequestLoaded) {
                  customDialogImgTitleDes(
                    button1: S.current.myOrders,
                    button2: S.current.home,
                    orderNumber: state.requestNumber ?? '',
                    onTab2: () => context.pushNamedAndRemoveUntil(
                      DRoutesName.navigationMenuRoute,
                      predicate: (route) => false,
                    ),
                    onTab1: () => context.pushNamedAndRemoveUntil(
                      DRoutesName.navigationMenuRoute,
                      predicate: (route) => false,
                      arguments: const {'initialIndex': 2},
                    ),
                    context: context,
                    title: S.current.requestSentSuccessfully,
                    des: S.current.requestSentSuccessfully,
                    imgPath: AssetRes.doubleCorrect,
                    isSvg: true,
                  );
                }
              },
              builder: (context, state) {
                return Form(
                  key: controller.requestFormKey,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSizes.padding * 1.5,
                    ),
                    child: Stack(
                      children: [
                        /// Scrollable content
                        SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// Date — gregorian + hijri
                              const DateDataWidget(),
                              const Sizer(height: 35),

                              /// Applicant data — name / unit / location
                              ApplicantDataWidget(
                                onOfficeChanged: (id, officeName) {
                                  controller.officeIdController.text =
                                      id.toString();
                                },
                              ),
                              const Sizer(height: 35),

                              /// Request details title
                              Text(
                                S.current.requestDetails,
                                style:
                                    Theme.of(context).textTheme.headlineMedium,
                              ),
                              const Sizer(height: 16),

                              /// Type / reason / description
                              const ComplaintRequestDataWidget(),
                              const Sizer(height: 35),

                              /// File upload — base64 saved to the cubit
                              FileUploadWidget(
                                onPickedFile: (fileName, base64String) {
                                  controller.attachmentFileNameController.text =
                                      fileName ?? '';
                                  controller.attachmentFileController.text =
                                      base64String ?? '';
                                },
                              ),

                              /// Extra space so content doesn't hide
                              /// behind the floating buttons.
                              const Sizer(height: 120),
                            ],
                          ),
                        ),

                        /// Floating create / delete buttons
                        state.isCreateRequestLoading
                            ? Center(
                                child: CircularProgressIndicator(
                                  color: ColorRes.primary,
                                ),
                              )
                            : CreateDeleteButtons(
                                deleteTab: () =>
                                    controller.deleteComplaintRequest(),
                                createTab: () {
                                  if (controller.requestFormKey.currentState!
                                      .validate()) {
                                    controller.createComplaintRequest();
                                  }
                                },
                              ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
