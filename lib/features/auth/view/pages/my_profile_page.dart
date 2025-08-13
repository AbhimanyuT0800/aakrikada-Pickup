import 'package:aakrikada_pickup/core/colorpallets/colorpallets.dart';
import 'package:aakrikada_pickup/features/auth/view/pages/edit_profile_page.dart';
import 'package:aakrikada_pickup/features/auth/view/widgets/log_out_alert_box_widget.dart';
import 'package:aakrikada_pickup/features/auth/view/widgets/profile_card_widget.dart';
import 'package:aakrikada_pickup/features/auth/view/widgets/select_language_alert_box_widget.dart';
import 'package:aakrikada_pickup/l10n/app_localizations.dart';

import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    // language provider
    final lang = AppLocalizations.of(context)!;

    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFDCFFF1), Color(0xFFCEF0FC)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Text(
                  lang.myAc,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colorpallets.primary,
                  ),
                ),
              ),

              //White Container
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 14, vertical: 16),
                  decoration: BoxDecoration(
                    color: Colorpallets.whiteColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                    ),
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 88,
                          height: 88,
                          child: Image.asset('assets/images/img_avathar.jpg'),
                        ),
                        SizedBox(height: 20),
                        // change.....
                        Text(
                          'User',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w400,
                            color: Colorpallets.blackColor,
                          ),
                        ),
                        // my profile scrtn
                        ProfileCardWidget(
                          icBgColor: Color(0Xffe3d0fe),
                          icon: Icon(
                            Icons.person,
                            color: Colorpallets.blueColor,
                          ),
                          title: lang.myProfile,
                          onTap: () {
                            // Nvigate to my profile page
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => EditMyProfilePage(),
                              ),
                            );
                          },
                        ),

                        // language sctn
                        ProfileCardWidget(
                          icBgColor: Color(0Xffcaefff),
                          icon: Icon(
                            Icons.translate_sharp,
                            color: Colorpallets.lightBlueColor,
                          ),
                          title: lang.selectLang,
                          onTap: () {
                            // Nvigate to  laguage selection page

                            showLanguageDialog(
                              context: context,
                              title: lang.selectLang,
                            );
                          },
                        ),

                        // logout
                        ProfileCardWidget(
                          icBgColor: Color(0Xfffee1d1),
                          icon: Icon(
                            Icons.power_settings_new_sharp,
                            color: Color(0XFFdf8057),
                          ),
                          title: lang.logOut,
                          isLogout: true,
                          onTap: () {
                            // Nvigate to logout confirm page

                            showLogoutConfirmationDialog(
                              context: context,

                              onConfirm: () {
                                // Logout methosds
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
