import 'dart:io';

import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/show_categories/show_categories_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/show_categories/show_categories_state.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/profile_setup_textfield.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/professional_profile_edit_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/professional_profile_edit_state.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/profile_cubits/add_service_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/profile_cubits/add_service_state.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/widgets/uploading_widget.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gap/gap.dart';
import 'package:image_picker/image_picker.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

class NewService extends StatefulWidget {
  const NewService({super.key});

  @override
  State<NewService> createState() => _NewServiceState();
}

class _NewServiceState extends State<NewService> {
  final TextEditingController serviceNameController = TextEditingController();

  final TextEditingController experience = TextEditingController();

  final TextEditingController servicePrice = TextEditingController();

  final TextEditingController discountedPrice = TextEditingController();

  final TextEditingController description = TextEditingController();

  Future<void> _pickImage(BuildContext context) async {
    final cubit = context.read<AddServiceCubit>();
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      final file = File(picked.path);
      cubit.addImage(file);
    }
  }

  Future<void> _pickFile(BuildContext context) async {
    final cubit = context.read<AddServiceCubit>();
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );
    if (result != null && result.files.single.path != null) {
      final file = File(result.files.single.path!);
      cubit.addCertificate(file);
    }
  }

  String? _selectedCategoryId;
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.grayScaffoldColor,
      appBar: CustomAppBar(
        backgrounColor: PrimaryColors.whiteColor,
        showUnderline: true,
        leadingIcon: Icons.chevron_left,
        onTap: () {
          Navigator.pop(context);
        },
        leadingIconColor: Color(0xffB8B8B8),
        leadingText: "Back",
        leadingTextStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 16,
              color: Color(0xffB8B8B8),
            ),
        text: "New Service",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: Color(0xff181818),
            ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _body(context),
          ],
        ),
      ),
      bottomNavigationBar: BlocBuilder<ProfessionalProfileEditCubit,
          ProfessionalProfileEditState>(builder: (context, state) {
        return BottomAppBar(
          height: context.height * 0.10,
          color: PrimaryColors.whiteColor,
          child: OrderStatusButton(
            onTap: () {
              final cubit = context.read<AddServiceCubit>();
              final addServiceState = cubit.state;

              final serviceName = serviceNameController.text.trim();
              final experienceText = experience.text.trim();
              final priceVal = double.tryParse(servicePrice.text.trim());
              final discountVal = double.tryParse(discountedPrice.text.trim());
              final descriptionVal = description.text.trim();

              final isTextFieldsFilled = serviceName.isNotEmpty &&
                  experienceText.isNotEmpty &&
                  priceVal != null &&
                  descriptionVal.isNotEmpty;

              final hasCategoryAndSkill =
                  addServiceState is AddServiceFormState &&
                      addServiceState.selectedCategory != null &&
                      addServiceState.selectedSkill != null;

              final hasFiles = cubit.hasImage && cubit.hasCertificate;

              if (!isTextFieldsFilled || !hasCategoryAndSkill || !hasFiles) {
                Fluttertoast.showToast(msg: "Please fill all required fields");
                return;
              }

              if (experienceText.contains('.') ||
                  int.tryParse(experienceText) == null) {
                Fluttertoast.showToast(
                    msg: "Experience must be a whole number (e.g. 5, 6)");
                return;
              }

              final experienceVal = int.parse(experienceText);

              if (discountVal != null && discountVal >= priceVal) {
                Fluttertoast.showToast(
                    msg: "Discounted price must be less than original price");
                return;
              }
              cubit.addNewService(
                categoryId: addServiceState.selectedCategory!,
                isAvailable: addServiceState.isAvailable,
                pricingType: "hourly",
                serviceName: serviceName,
                experience: experienceVal,
                pricing: priceVal,
                discountedPrice: discountVal ?? priceVal,
                description: descriptionVal,
              );
            },
            borderColor: PrimaryColors.lightGray,
            height: context.height * 0.05,
            textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 16,
                  color: PrimaryColors.whiteColor,
                ),
            buttonColor: PrimaryColors.darkGreenColor,
            text: "Save",
          ),
        );
      }),
    );
  }

  Widget _body(BuildContext context) {
    return BlocConsumer<AddServiceCubit, AddServiceState>(
      listener: (context, state) {
        if (state is AddserviceFailure) {
          Fluttertoast.showToast(msg: state.message);
        } else if (state is AddServiceSuccess) {
          Fluttertoast.showToast(msg: "Service added successfully!");
          Future.delayed(Duration(milliseconds: 500), () {
            context.read<AddServiceCubit>().resetForm();
          });
        }
      },
      builder: (context, state) {
        final cubit = context.read<AddServiceCubit>();
        final isLoading = state is AddServiceLoading;
        final formState =
            state is AddServiceFormState ? state : AddServiceFormState();

        return Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  _buildFormContent(context, formState, cubit),
                ],
              ),
            ),
            if (isLoading)
              Positioned.fill(
                child: Container(
                  color: Colors.black.withOpacity(0.3),
                  child: const Center(child: CircularProgressIndicator()),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildFormContent(BuildContext context, AddServiceFormState formState,
      AddServiceCubit cubit) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "New Service",
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: PrimaryColors.selectPaymentTextColor,
                        fontSize: 20,
                      ),
                ),
                Row(
                  children: [
                    Text(
                      formState.isAvailable ? "Available" : "Not Available",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: formState.isAvailable
                                ? PrimaryColors.darkGreenColor
                                : PrimaryColors.paymentFeeColor,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(width: 8),
                    Transform.scale(
                      scale: 0.7,
                      child: Switch(
                        value: formState.isAvailable,
                        onChanged: (value) {
                          context.read<AddServiceCubit>().availability(value);
                        },
                        activeTrackColor: PrimaryColors.darkGreenColor,
                        activeColor: PrimaryColors.whiteColor,
                        inactiveTrackColor: PrimaryColors.lightGray,
                        inactiveThumbColor: PrimaryColors.whiteColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const Gap(20),
            Text(
              "Service Name",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 15,
                  ),
            ),
            const Gap(10),
            ProfileSetupTextfield(
              textInputType: TextInputType.text,
              controller: serviceNameController,
              backgroundColor: PrimaryColors.whiteColor,
              hintText: "Enter Service Name",
              hintStyle: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(fontSize: 16, color: PrimaryColors.darkPurple),
            ),
            const Gap(15),
            Text(
              "Service Category",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 15,
                  ),
            ),
            const Gap(10),
            BlocBuilder<ShowCategoriesCubit, ShowCategoriesState>(
                builder: (context, state) {
              if (state is ShowCategoriesLoaded) {
                final categories = state.categories;
                return DropdownButtonFormField<String>(
                  dropdownColor: PrimaryColors.whiteColor,
                  focusColor: PrimaryColors.whiteColor,
                  icon: Icon(
                    Icons.expand_more,
                    color: PrimaryColors.paymentFeeColor,
                  ),
                  hint: Text(
                    'Select Service Category',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: PrimaryColors.paymentFeeColor,
                        ),
                  ),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: PrimaryColors.whiteColor,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: AppBorderRadius.BORDER_RADIUS_8,
                      borderSide: BorderSide(
                        color: PrimaryColors.lightGray,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: AppBorderRadius.BORDER_RADIUS_8,
                      borderSide: BorderSide(
                        color: PrimaryColors.lightGray,
                      ),
                    ),
                    hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: PrimaryColors.darkBlack,
                        ),
                    border: OutlineInputBorder(),
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                  ),
                  value: _selectedCategoryId,
                  items: categories.map((category) {
                    return DropdownMenuItem<String>(
                      value: category.id,
                      child: Text(
                        category.name,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: PrimaryColors.paymentFeeColor,
                            ),
                      ),
                    );
                  }).toList(),
                  onChanged: (newCategoryId) {
                    _selectedCategoryId = newCategoryId;
                    final selectedCategory = categories.firstWhere(
                      (cat) => cat.id == newCategoryId,
                    );
                    cubit.selectedCategory(selectedCategory.id);
                  },
                );
              }
              return SizedBox.shrink();
            }),
            const Gap(15),
            Text(
              "Relevant Skills",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 15,
                  ),
            ),
            const Gap(10),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: formState.skillOptions.isEmpty ? () {} : null,
              child: AbsorbPointer(
                absorbing: formState.skillOptions.isEmpty,
                child: MultiSelectDialogField<String>(
                  backgroundColor: PrimaryColors.whiteColor,
                  chipDisplay: MultiSelectChipDisplay.none(),
                  items: formState.skillOptions
                      .map((skill) => MultiSelectItem<String>(skill, skill))
                      .toList(),
                  title: Text(
                    "Choose Skills",
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(color: PrimaryColors.fullBlack),
                  ),
                  selectedColor: PrimaryColors.paymentFeeColor,
                  decoration: BoxDecoration(
                    color: PrimaryColors.whiteColor,
                    borderRadius: AppBorderRadius.BORDER_RADIUS_8,
                    border: Border.all(
                      color: PrimaryColors.lightGray,
                    ),
                  ),
                  buttonIcon: Icon(
                    Icons.expand_more,
                    color: PrimaryColors.paymentFeeColor,
                  ),
                  buttonText: Text(
                    "Choose Skills",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: PrimaryColors.paymentFeeColor,
                        ),
                  ),
                  initialValue: formState.selectedSkill ?? [],
                  onConfirm: (List<String> selected) {
                    cubit.selectMultipleSkills(selected);
                  },
                ),
              ),
            ),
            const Gap(15),
            Text(
              "Experience",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 15,
                  ),
            ),
            const Gap(10),
            ProfileSetupTextfield(
              textInputType: TextInputType.number,
              controller: experience,
              backgroundColor: PrimaryColors.whiteColor,
              hintText: "Experience in years",
              hintStyle: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(fontSize: 16, color: PrimaryColors.darkPurple),
            ),
            const Gap(15),
            Text(
              "Pricing",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 15,
                  ),
            ),
            const Gap(10),
            ProfileSetupTextfield(
              textInputType: TextInputType.number,
              controller: servicePrice,
              backgroundColor: PrimaryColors.whiteColor,
              hintText: "Enter Service Pricing",
              hintStyle: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(fontSize: 16, color: PrimaryColors.darkPurple),
            ),
            const Gap(15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Discounted Price",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: PrimaryColors.selectPaymentTextColor,
                        fontSize: 15,
                      ),
                ),
                Text(
                  "Optional",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: PrimaryColors.selectPaymentTextColor,
                        fontSize: 12,
                      ),
                ),
              ],
            ),
            const Gap(10),
            ProfileSetupTextfield(
              textInputType: TextInputType.number,
              controller: discountedPrice,
              backgroundColor: PrimaryColors.whiteColor,
              hintText: "Enter Service Pricing",
              hintStyle: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(fontSize: 16, color: PrimaryColors.darkPurple),
            ),
            const Gap(15),
            BlocBuilder<AddServiceCubit, AddServiceState>(
              builder: (context, state) {
                if (state is AddServiceFormState) {
                  return Column(
                    children: [
                      Text(
                        "Upload Service Image",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: PrimaryColors.selectPaymentTextColor,
                              fontSize: 15,
                            ),
                      ),
                      const Gap(10),
                      UploadingWidget(
                        file: state.serviceImage,
                        onTap: () => _pickImage(context),
                      ),
                      const Gap(15),
                      Text(
                        "Certificate of Service",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: PrimaryColors.selectPaymentTextColor,
                              fontSize: 15,
                            ),
                      ),
                      const Gap(10),
                      UploadingWidget(
                        file: state.certificate,
                        onTap: () => _pickFile(context),
                      ),
                    ],
                  );
                }
                return const SizedBox.shrink();
              },
            ),
            const Gap(15),
            Text(
              "Service Description",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 15,
                  ),
            ),
            const Gap(10),
            Container(
              decoration: BoxDecoration(
                  borderRadius: AppBorderRadius.BORDER_RADIUS_8,
                  color: PrimaryColors.whiteColor),
              child: TextField(
                style: TextStyle(color: PrimaryColors.darkBlack),
                controller: description,
                cursorColor: PrimaryColors.paymentFeeColor,
                cursorHeight: 18,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: "Write Description",
                  hintStyle: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: PrimaryColors.darkBlack, fontSize: 14),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: PrimaryColors.lightGray),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: PrimaryColors.lightGray),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: PrimaryColors.lightGray),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: PrimaryColors.lightGray),
                  ),
                ),
              ),
            ),
          ],
        ),
        Gap(10),
      ],
    ).padding(
      EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
    );
  }
}
