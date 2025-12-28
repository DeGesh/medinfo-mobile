
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/common/widgets/user_mediumname.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/user/dashboard/components/user_menu.dart';
import 'package:degesh/presentation/user/records/blocs/user_record_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_record_states.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class UserConsents extends StatefulWidget {
  const UserConsents({super.key});

  @override
  State<UserConsents> createState() => _UserConsentsState();
}

class _UserConsentsState extends State<UserConsents> {
   AppUser? user;

   @override
   void initState() {
    super.initState();
    final authBloc = context.read<AuthBloc>();
    setState(() {
      user = authBloc.appUser;
    });
    final recordBloc = context.read<UserRecordBloc>();
    recordBloc.getConsentList(user!.uid);
   
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const MediumText(text: "Consents"),
        centerTitle: true,
      
      ),

      drawer: const UserMenu(hiddenRoute: "consent"),
      body: BlocConsumer<UserRecordBloc,UserRecordStates>(
        builder:(context,state){
          if(state is GettingConsent){
            return ThemeHelper().pageLoader();
          }
          else if(state is GettingConsentSuccess){
            return SafeArea(
        child: ListView(
          children: [
            ThemeHelper().gap(context, 0.01),
            Container(
              decoration: ThemeHelper().containerDecoration(),
              padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 10),
              child: const Row(
                children: [
                  Expanded(
                    child: SmallText(text: "By giving consent, you grant the health professional access to your health records,medical conditions,and every data about you on the platform"),
                  )
                ],
              ),
            ),

            ThemeHelper().gap(context,0.01),

             Container(
              decoration: ThemeHelper().containerDecoration(),
              padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 10),
              child: const Row(
                children: [
                  Expanded(
                    child: SmallText(text: "Note : To give a health professional consent, check the box and uncheck when you want to relieve the consent given"),
                  )
                ],
              ),
            ),
            ThemeHelper().gap(context, 0.01),

            state.consentList.isEmpty == true ? const Center(
              child: MediumText(text: "You have no bookings and so cant give consent"),
            ) : Column(
              children: state.consentList.map((data){
                return Container(
                  margin: const EdgeInsets.only(bottom:10.0),
                  decoration: ThemeHelper().containerDecoration(),
                  padding:ThemeHelper().widgetPadding(horizontal: 15, vertical: 10),
                  child: CheckboxListTile(
                    value:data["is_allowed"],
                    onChanged: (value) async{
                      print(data["is_allowed"]);
                     try{
                      if(data["is_allowed"] == false){
                        var consentId = DateTime.now().millisecondsSinceEpoch.toString();
                        await FirebaseFirestore.instance.collection("consents").doc(consentId).set({
                        "staff_id" : data["staff_id"],
                        "is_allowed" : true,
                        "organization_id" : data["organization_id"],
                        "consent_id" : consentId,
                        "user_id" : user!.uid
                        });

                        var consentIndex = state.consentList.indexOf(data);
                        setState(() {
                          state.consentList.remove(data);
                          state.consentList.insert(consentIndex, {
                            "staff_name" : data["staff_name"],
                        "staff_id" : data["staff_id"],
                        "is_allowed" : true,
                        "organization_id" : data["organization_id"],
                        "consent_id" : consentId,
                          });
                        });
                      }else{
                        await FirebaseFirestore.instance.collection("consents").doc(data["consent_id"]).delete();
                          var consentIndex = state.consentList.indexOf(data);
                         setState(() {
                          state.consentList.remove(data);
                          state.consentList.insert(consentIndex, {
                        "staff_id" : data["staff_id"],
                        "is_allowed" : false,
                        "organization_id" : data["organization_id"],
                          });
                        });
                      }
                     }catch(e){
                      print(e.toString());
                     }
                    },

                    title: UserMediumName(id:data["staff_id"])
                  ),
                );
              }).toList(),
            )
          ],
        ),
      );
          }else return const SizedBox();
        }, 
        listener: (context,state){
          if(state is GettingConsentError){
            ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
          }
        })
    );
  }
}