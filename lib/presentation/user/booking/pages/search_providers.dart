import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/providers_card.dart';
import 'package:degesh/data/models/organization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SearchProviders extends StatefulWidget {
  final List<Organization> providers;
  const SearchProviders({super.key,required this.providers});

  @override
  State<SearchProviders> createState() => _SearchProvidersState(providers);
}

class _SearchProvidersState extends State<SearchProviders> {
  List<Organization>? providers;
 _SearchProvidersState(this.providers);
 final TextEditingController searchController = TextEditingController();
 List serachTerms = [
  "city","state/region","specialization"
 ];
 List<Organization> searchResults = [];
 dynamic searchTerm = "city";
 bool isSearching = false;
 search(){
  if(searchController.text.isEmpty){
    setState(() {
      searchResults = [];
      isSearching = false;
    });
  }else{
    List<Organization> result = [];
    if(searchTerm == "city"){
      result = providers!.where((provider) => provider.city.toLowerCase().contains(searchController.text.toLowerCase())).toList();
    }else if(searchTerm == "state/region"){
            result = providers!.where((provider) => provider.state.toLowerCase().contains(searchController.text.toLowerCase())).toList();
    }else{
            result = providers!.where((provider) => provider.specialization.toLowerCase().contains(searchController.text.toLowerCase())).toList();
    }

     setState(() {
        searchResults = result;
        isSearching = true;
      });
  }
 }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: MediumText(text: "Search Health care providers"),
      ),

      body:SafeArea(child: ListView(
        children: [
         Container(
          decoration: ThemeHelper().containerDecoration2(),
          padding: ThemeHelper().widgetPadding(horizontal: 20, vertical: 20),
          child: TextFormField(
            onChanged: (value){
              search();
            },
            controller: searchController,
            style:inputStyle(),
            decoration:InputDecoration(
              hintText: "Enter $searchTerm to search"
            )
          ),
         ),

         ThemeHelper().gap(context, 0.03),

         isSearching == false ? const SizedBox() : Column(
         children: searchResults.isEmpty ? [
        ErrorPage(message: "No result found")
         ] : searchResults.map((provider){
          return ProvidersCard(provider: provider);
         }).toList(),
                   )



        ],
      )),

      bottomSheet: Container(
        width:double.maxFinite,
        padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.03,vertical: 20.0),
        height: MediaQuery.of(context).size.height* 0.1,
        color:Color(0xFFFFFFFF),
        child:  Container(
                width:double.maxFinite,
                     margin:const EdgeInsets.only(bottom:15.0,top:5.0),
                     padding:const EdgeInsets.only(left:10.0,right:10.0),
                      decoration:BoxDecoration(
                       borderRadius:BorderRadius.circular(20.0),
                       border:Border.all(
                         color:Colors.grey,width:1.0
                       ),
                      
                      ),
                     child: DropdownButtonHideUnderline(
                       child: DropdownButton(
                         value:searchTerm,
                         items: serachTerms.map((item){
                           return DropdownMenuItem(value:item,child: Text("Search By $item",style:GoogleFonts.nunitoSans(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0)));
                         }).toList(), 
                         onChanged: (value){
                           setState(() {
                searchTerm = value;
                           });
                         }
                         ),
                     )
                   ),
      ),
    );
  }
}