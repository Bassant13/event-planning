import 'package:evently_final/l10n/app_translation.dart';
import 'package:evently_final/ui/core/widgets/custom_rounded-purple_button.dart';
import 'package:evently_final/ui/core/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';

import '../core/assets/images.dart';
import '../core/validation.dart';
import 'home_tab.dart';

class ResetPassword extends StatefulWidget{
  static const String routeName = 'reset password';

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  final formKey = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
      body: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 50),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(
                  AppImages.resetPassword,
                ),
                SizedBox(height: 20,),
                CustomTextFormField(
                    hint: getTranslations(context).email,
                    icon: Icons.email,
                    controller: emailController,
                    validator: (email) => Validation.validateEmail(emailController.text,context)
                ),
                SizedBox(height: 20,),
                CustomRoundedPurpleButton(
                    title: getTranslations(context).reset_password,
                    onClick: (){
                      if(formKey.currentState!.validate()){
                        Navigator.pushNamed(context, HomeTab.routeName);
                      }
                    },
                )
              ],
            ),
          ),
        ),
      ),
    )
    );
  }
}