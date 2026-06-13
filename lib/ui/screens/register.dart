import 'package:evently_final/l10n/app_translation.dart';
import 'package:evently_final/ui/core/assets/images.dart';
import 'package:evently_final/ui/core/widgets/custom_rounded-purple_button.dart';
import 'package:evently_final/ui/core/widgets/custom_text_form_field.dart';
import 'package:evently_final/ui/core/widgets/language_animated_toggle_switch.dart';
import 'package:flutter/material.dart';

import '../core/validation.dart';
import 'home_tab.dart';
import 'login.dart';

class Register extends StatefulWidget{
  static const String routeName = 'register';

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final formKey = GlobalKey<FormState>();

  TextEditingController nameController = TextEditingController();

  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  TextEditingController confirmPasswordController = TextEditingController();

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
                  children: [
                    Image.asset(
                      AppImages.appLogo,
                      color: Theme.of(context).primaryColor,
                    ),
                    SizedBox(height: 20,),
                    CustomTextFormField(
                       hint: getTranslations(context).name,
                       icon: Icons.perm_identity_outlined,
                       controller: nameController,
                        validator: (name) => Validation.validateName(nameController.text,context)

                    ),
                    SizedBox(height: 15,),
                    CustomTextFormField(
                        hint: getTranslations(context).email,
                        icon: Icons.email,
                        controller: emailController,
                        validator: (email) => Validation.validateEmail(emailController.text,context)
                    ),
                    SizedBox(height: 15,),
                    CustomTextFormField(
                        hint: getTranslations(context).password,
                        icon: Icons.lock,
                        controller: passwordController,
                      isPassword: true,
                        validator: (password) => Validation.validatePassword(passwordController.text,context)
                    ),
                    SizedBox(height: 15,),
                    CustomTextFormField(
                        hint: getTranslations(context).re_password,
                        icon: Icons.lock,
                        controller: confirmPasswordController,
                      isPassword: true,
                        validator: (confirmPassword) => Validation.validateConfirmPassword(confirmPasswordController.text,passwordController.text,context)
                    ),
                    SizedBox(height: 20,),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        CustomRoundedPurpleButton(
                          onClick: (){
                            if(formKey.currentState!.validate()){
                              Navigator.pushNamed(context, HomeTab.routeName);
                            }
                          },
                          title: getTranslations(context).create_account,
                        ),
                      ],
                    ),
                    SizedBox(height: 20,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          getTranslations(context).already_have_account,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        InkWell(
                          onTap: (){
                            Navigator.pushNamed(context, Login.routeName);
                          },
                          child: Text(
                            getTranslations(context).login,
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: 20,),
                    LanguageAnimatedToggleSwich()
                  ],
                ),
              ),
            ),
          ),
        )
    );
  }
}