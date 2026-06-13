import 'package:evently_final/l10n/app_translation.dart';
import 'package:evently_final/ui/core/assets/images.dart';
import 'package:evently_final/ui/core/mobile_size.dart';
import 'package:evently_final/ui/core/validation.dart';
import 'package:evently_final/ui/core/widgets/custom_rounded-purple_button.dart';
import 'package:evently_final/ui/core/widgets/custom_text_form_field.dart';
import 'package:evently_final/ui/core/widgets/language_animated_toggle_switch.dart';
import 'package:evently_final/ui/screens/home_tab.dart';
import 'package:evently_final/ui/screens/register.dart';
import 'package:evently_final/ui/screens/reset_password.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Login extends StatefulWidget{
  static const String routeName = 'login';

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 50),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                         Image.asset(
                           AppImages.appLogo,
                           color: Theme.of(context).primaryColor,
                         ),
                       SizedBox(height: 20,),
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
                        validator: (password) => Validation.validatePassword(passwordController.text,context)
                    ),
                    SizedBox(height: 15,),
                    Padding(
                      padding:  EdgeInsets.only(left: getMobileScreenWidth(context)*.45),
                      child: InkWell(
                        onTap: (){
                          Navigator.pushNamed(context, ResetPassword.routeName);
                        },
                        child: Text(
                          '${getTranslations(context).forget_password}?',
                          style: Theme.of(context).textTheme.displaySmall,
                        ),
                      ),
                    ),
                    SizedBox(height: 20,),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        CustomRoundedPurpleButton(
                            title: getTranslations(context).login,
                            onClick: (){
                              if(formKey.currentState!.validate()){
                               Navigator.pushNamed(context, HomeTab.routeName);
                              }
                            },
                        ),
                      ],
                    ),
                    SizedBox(height: 20,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          getTranslations(context).do_not_have_account,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        InkWell(
                          onTap: (){
                            Navigator.pushNamed(context, Register.routeName);
                          },
                          child: Text(
                            getTranslations(context).create_account,
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20,),
                    Padding(
                     padding: const EdgeInsets.symmetric(horizontal: 10),
                     child: Row(
                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                       children: [
                         Container(
                           height: 2,
                           width: getMobileScreenWidth(context)*.35,
                           color: Theme.of(context).primaryColor,
                         ),
                         Text(
                           getTranslations(context).or,
                           style: Theme.of(context).textTheme.displayMedium,
                         ),
                         Container(
                           height: 2,
                           width: getMobileScreenWidth(context)*.35,
                           color: Theme.of(context).primaryColor,
                         ),
                       ],
                     ),
                   ),
                    SizedBox(height: 20,),
                    ElevatedButton(
                        onPressed: (){},
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 10,horizontal: 50),
                        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: BorderSide(
                            //width: 2,
                            color: Theme.of(context).primaryColor
                          )
                        )
                      ),
                        child:  Row(
                          children: [
                            SvgPicture.asset(AppImages.googleImage),
                            SizedBox(width: 10,),
                            Text(
                              getTranslations(context).login_with_google,
                              style: Theme.of(context).textTheme.bodyMedium,
                            )
                          ],
                        )
                    ),
                    SizedBox(height: 20,),
                    LanguageAnimatedToggleSwich(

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