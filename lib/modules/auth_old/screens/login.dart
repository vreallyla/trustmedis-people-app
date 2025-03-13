import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/validate_keys.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/models/branch_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/input_combobox.dart';

import 'package:trustmedis_careezy/modules/auth_old/controllers/login_controller.dart';
import 'package:trustmedis_careezy/modules/auth_old/screens/forgot_password.dart';
import 'package:trustmedis_careezy/modules/auth_old/screens/register.dart';

import 'package:trustmedis_careezy/styles/text.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_icon.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_secondary.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_text_primary.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_text_secondary.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_text.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/auth_scafold.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final loadingC = Get.find<LoadingController>();

  final loginC = Get.put(LoginController());

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return AuthScafold(
      title: 'Welcome to HRIS',
      description:
          'Lorem ipsum dolor sit amet consectetur. Parturient gravida augue egestas tellus ultrices volutpat. Nisl tellus urna dis dapibus placerat lectus libero',
      footer: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Didnt have an account?",
            style: textDescSecondary,
          ),
          ButtonTextPrimary(
              onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const Register())),
              buttonText: 'Register Here')
        ],
      ),
      child: Form(
        key: formKey,
        child: Column(children: [
          // START: EMAIL
          InputText(
            rules: const [InputTextRules.required],
            name: LoginController.vUsername,
            formHelpers: loginC.formHelpers,
            controller:
                loginC.formHelpers.getTextController(LoginController.vUsername),
            label: 'Username',
          ),
          // END: EMAIL

          // START: PASSWORD
          InputText(
            rules: const [InputTextRules.required],
            name: LoginController.vPassword,
            formHelpers: loginC.formHelpers,
            controller:
                loginC.formHelpers.getTextController(LoginController.vPassword),
            label: 'Password',
            obscureText: true,
          ),
          // END: PASSWORD

          // START: INPUT COMBOBOX
          InputComboBox(
            label: 'Branch',
            hideSearchInput: true,
            rules: const [InputComboBoxRules.required],
            name: LoginController.kBranch,
            formHelpers: loginC.formHelpers,
            values:
                loginC.formHelpers.getComboBoxValues(LoginController.kBranch),
            data: BranchModel.data,
            withoutEnterSpace: true,
          ),
          // END: INPUT COMBOBOX
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              ButtonTextSecondary(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                      builder: (context) => const ForgotPassword()),
                ),
                buttonText: 'Forgot Password?',
              ),
            ],
          ),
          const SizedBox(
            height: 16,
          ),
          Obx(
            () => ButtonSecondary(
                isLoading: loadingC.getVars(ValidateKeys.loginForm),
                textButton: 'Login',
                // onPressed: () => Navigator.of(context)
                //     .push(MaterialPageRoute(builder: (context) => const Screen())),
                onPressed: loginC.send,
                width: double.infinity,
                py: 20),
          ),
          const SizedBox(
            height: 16,
          ),
          const Text(
            "or continue with",
            style: TextStyle(color: Colors.white),
          ),
          const SizedBox(
            height: 20,
          ),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // button login w/ facebook
              ButtonIcon(
                onPressed: null,
                imgUrl: 'assets/icons/facebook.svg',
                isSvg: true,
              ),

              SizedBox(
                width: 12,
              ),

              // button login w/ google
              ButtonIcon(
                onPressed: null,
                imgUrl: 'assets/icons/google.svg',
                isSvg: true,
              ),
            ],
          ),
        ]),
      ),
    );
  }
}
