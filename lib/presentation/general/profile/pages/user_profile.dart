import 'package:cached_network_image/cached_network_image.dart';
import 'package:csc_picker/csc_picker.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/presentation/general/profile/pages/update_profile.dart';
import 'package:degesh/presentation/user/dashboard/components/user_menu.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:provider/provider.dart';

class UserProfile extends StatefulWidget {
  final AppUser user;
  const UserProfile({super.key,required this.user});

  @override
  State<UserProfile> createState() => _UserProfileState(user);
}

class _UserProfileState extends State<UserProfile> {
 AppUser? user;
 _UserProfileState(this.user);
 final TextEditingController nameController = TextEditingController();
 final TextEditingController phoneController = TextEditingController();
 final TextEditingController addressController = TextEditingController();
 dynamic userPrUserProfileCountry;
  String? userPrUserProfileState;
  String? userPrUserProfileCity;
   String? countryCode;
  FirebaseAuth auth = FirebaseAuth.instance;

 @override
 void initState() {
    super.initState();
    nameController.text = user!.name;
    phoneController.text = user!.phone;
    addressController.text = user!.address;
  }







  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
    
        title: MediumText(text:user!.name + " personal profile"),
        centerTitle: true,
      ),
      drawer: user!.usertype == "Organization" ? const SizedBox() /*DirectorMenu(hiddenRoute: "personal profile")*/ : SizedBox(
        child: user!.usertype == "Staff" ? const SizedBox() /*StaffMenu(hiddenRoute: "personal profile")*/ : SizedBox(
          child: user!.usertype == "Cordinator" ? const SizedBox() /*CordinatorMenu(hiddenRoute: "personal profile")*/ : const UserMenu(hiddenRoute: "personal profile")
        ) ,
      ),
      body:SafeArea(
        child: ListView(
          children: [
            ThemeHelper().gap(context, 0.02),
          user!.image == "" ? const SizedBox() :  Container(
              height: MediaQuery.of(context).size.width * 0.8,
              width:double.maxFinite,
              child: CachedNetworkImage(
                imageUrl: user!.image,
                imageBuilder: (context,userPrUserProfileimage){
                  return Image(image: userPrUserProfileimage,fit:BoxFit.cover);
                },
                ),
            ),
            ThemeHelper().gap(context,0.02),

            Container(
              decoration: ThemeHelper().containerDecoration(),
              padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 10.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                    const MediumText(text: "Name : "),
                    MediumText(text: "${user!.title} ${user!.name}")
                  ],),
                  ThemeHelper().gap(context, 0.02),

                    Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                    const MediumText(text: "Email : "),
                    MediumText(text: user!.email)
                  ],),
                  ThemeHelper().gap(context, 0.02),

                    Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                    const MediumText(text: "Phone : "),
                    MediumText(text: user!.phone)
                  ],),
                  ThemeHelper().gap(context, 0.02),

                    Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                    const MediumText(text: "Country : "),
                    MediumText(text: user!.country)
                  ],),
                  ThemeHelper().gap(context, 0.02),

                    Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                    const MediumText(text: "State/Region : "),
                    MediumText(text: user!.state)
                  ],),
                  ThemeHelper().gap(context, 0.02),

                    Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                    const MediumText(text: "City : "),
                    MediumText(text: user!.city)
                  ],),
                  ThemeHelper().gap(context, 0.02),

                    Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                    const MediumText(text: "Address : "),
                    MediumText(text: user!.address)
                  ],),
                  ThemeHelper().gap(context, 0.02),

              

                  ThemeHelper().gap(context,0.03),

                    user!.usertype == "Staff" ? Column(
                    children: [
                      Row(
                        children: [
                          Expanded(child: MediumText(text: "Notice : To update your profile,please chat up your director"),)
                        ],
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const MediumText(text: "Chat Director"),
                          IconButton(onPressed: (){
                           // Navigator.push(context,MaterialPageRoute(builder:(context) => const DirectorChat()));
                          }, icon: Icon(Icons.message,color:Constants().primaryBackground))
                        ],
                      )
                    ],
                  ) : SizedBox(
                    width:double.maxFinite,
                    child:auth.currentUser!.uid == user!.uid ?  BigButton(context, text: "Update Profile", pressed: (){
                     Navigator.push(context,MaterialPageRoute(builder:(context) => UpdateProfile(user:user!)));
                    }, isLoading: false) : const SizedBox(),
                  ),
                  ThemeHelper().gap(context, 0.03)
                ],
              ),
            )
          ],
        ),
      )
    );
  }
}