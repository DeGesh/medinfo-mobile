
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/modal_top.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/allergy.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_record_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_record_states.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

class UserAllergies extends StatefulWidget {
  const UserAllergies({super.key});

  @override
  State<UserAllergies> createState() => _UserAllergiesState();
}

class _UserAllergiesState extends State<UserAllergies> {
CollectionReference allergies = FirebaseFirestore.instance.collection("allergies");
final TextEditingController allergyController = TextEditingController();
final TextEditingController description = TextEditingController();
AppUser? user;
final GlobalKey<FormState> formkey = GlobalKey<FormState>();


saveAllergy(){
  final recordBloc = context.read<UserRecordBloc>();
  Allergy allergy = Allergy(
    id: DateTime.now().millisecondsSinceEpoch.toString(),
     allergy: allergyController.text, 
    description: description.text, 
    userId: user!.uid);
recordBloc.addAllergy(allergy,user!.uid);

}


addAllergy() async{
  await showModalBottomSheet(
    isScrollControlled: true,
    isDismissible: true,
    context: context, builder: (BuildContext context){
    return StatefulBuilder(builder: (BuildContext context,setstate){
      return Padding(
        padding: EdgeInsets.only(bottom:MediaQuery.of(context).viewInsets.bottom),
        child: Container(
          height: MediaQuery.of(context).size.height * 0.6,
          padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04,vertical: 10.0),
          child: Form(
            key:formkey,
            child: Column(
              children: [
                const ModalTop(),
                ThemeHelper().gap(context, 0.01),
                const Row(
                  children: [
                    MediumText(text: "Add allergy")
                  ],
                ),
                ThemeHelper().gap(context, 0.01),
              
                TextFormField(controller: allergyController,keyboardType: TextInputType.text,
                style:inputStyle(),
                validator: (value){
                  if(value!.isEmpty){
                    return "please enter an allergy";
                  }
                  return null;
                },
                decoration:InputDecoration(hintText: "Allergy")
                ),
        
        
                ThemeHelper().gap(context,0.02),
                Row(
                  children: [
                    MediumText(text: "Description")
                  ],
                ),
                const SizedBox(height:5.0),
                TextFormField
                (controller: description,keyboardType: TextInputType.text,style:inputStyle(),
                minLines: 2,
                maxLines: 5,
                ),



                ThemeHelper().gap(context,0.02),
        
        
        
                 SizedBox(
                  width:double.maxFinite,
                   child: BlocConsumer<UserRecordBloc,UserRecordStates>(
                    builder: (context,state){
                      if(state is AddingAllergy){
                        return BigButton(context, text: "Save", pressed: ()async{
                   }, isLoading: true);
                      }else{
                        return BigButton(context, text: "Save", pressed: ()async{
                      saveAllergy();
                   }, isLoading:false);
                      }
                    }, 
                    listener:(context,state){
                      if(state is AddingAllergyError){
                        ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                      }else if(state is AddingAllergySuccess){
                        allergyController.clear();
                        description.clear();
                        Navigator.pop(context);
                      }
                    }),
                 )
              ],
            ),
          ),
        ),
      );
    });
  });

  setState(() {
  });
}



@override
void initState() {
    super.initState();
    final authBloc = context.read<AuthBloc>();
    setState(() {
      user = authBloc.appUser;
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
     
        title: const MediumText(text: 'My Allergies'),
      ),

    

      body:StreamBuilder(
        stream:allergies.where("user_id",isEqualTo:user!.uid).snapshots(),
        builder:(context,AsyncSnapshot<QuerySnapshot>allergyStreams){
          if(allergyStreams.hasData){
            if(allergyStreams.data!.docs.isNotEmpty){
              return ListView.builder(
                itemCount:allergyStreams.data!.docs.length,
                itemBuilder:(context,index){
                  final DocumentSnapshot allergy = allergyStreams.data!.docs[index];
                  return Container(
                    margin:const EdgeInsets.only(bottom: 5.0,top:2.5),
                    decoration: ThemeHelper().containerDecoration(),
                    padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 15),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MediumText(text: allergy["allergy"].toUpperCase()),
                            IconButton(onPressed: ()async{
                             try{
                              await FirebaseFirestore.instance.collection("allergies").doc(allergy["allergy_id"]).delete();
                             }catch(e){
                              print(e.toString());
                             }
                            }, icon: Icon(Icons.cancel,size:20.0))
                          ],
                        ),

                        ThemeHelper().gap(context,0.01),
                        Row(
                          children: [
                            Expanded(child: SmallText(text: allergy["description"]),)
                          ],
                        )
                      ],
                    ),
                  );
                }
              );
            }else{
              return const Center(
                child: MediumText(text: "You have not added any allergy"),
              );
            }
          }else{
            return const SizedBox();
          }
        }
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Constants().primaryBackground,
        onPressed: (){
        addAllergy();
      },
      child: const Icon(Icons.add,color:Color(0xFFFFFFFF),size:20.0),),
    );
  }
}