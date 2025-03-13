import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/modules/auth_old/screens/login.dart';
import 'package:trustmedis_careezy/styles/text.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_secondary.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_text_primary.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_checkbox.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_text.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/auth_scafold.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  TextEditingController firstnameC = TextEditingController();
  TextEditingController lastnameC = TextEditingController();
  TextEditingController usernameC = TextEditingController();
  TextEditingController passwordC = TextEditingController();
  TextEditingController repasswordC = TextEditingController();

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
            "Already have an account?",
            style: textDescSecondary,
          ),
          ButtonTextPrimary(
              onPressed: () => Navigator.of(context)
                  .push(MaterialPageRoute(builder: (context) => const Login())),
              buttonText: 'Login Here')
        ],
      ),
      child: Column(children: [
        InputText(
          name: 'firstname',
          controller: firstnameC,
          label: 'Firstname',
        ),
        const SizedBox(
          height: 16,
        ),
        InputText(
          name: 'lastname',
          controller: lastnameC,
          label: 'Lastname',
        ),
        const SizedBox(
          height: 16,
        ),
        InputText(
          name: 'username',
          controller: usernameC,
          label: 'Username',
        ),
        const SizedBox(
          height: 16,
        ),
        InputText(
          name: 'password',
          controller: passwordC,
          label: 'Password',
        ),
        const SizedBox(
          height: 16,
        ),
        InputText(
          name: 're_password',
          controller: repasswordC,
          label: 'Re-Password',
        ),
        const SizedBox(
          height: 8,
        ),
        const InputCheckbox(),
        const SizedBox(
          height: 36,
        ),
        const ButtonSecondary(
            textButton: 'Register',
            onPressed: null,
            width: double.infinity,
            py: 20),
      ]),
    );
  }
}
