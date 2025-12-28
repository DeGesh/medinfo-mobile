
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/presentation/auth/pages/login.dart';
import 'package:degesh/presentation/auth/pages/signup.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Carousel extends StatefulWidget {
  const Carousel({super.key});

  @override
  State<Carousel> createState() => _CarouselState();
}

class _CarouselState extends State<Carousel> {

List images = [
  {"image":AppImages.carousel1,"caption":"Track your health","writeup":"DeGesh Medinfo helps you keep track of your health status"},
  {"image":AppImages.carousel2,"caption":"Control your health information","writeup":"DeGesh Medinfo helps you give access or deny access to your personal medical information"},
    {"image":AppImages.carousel3,"caption":"Access medical professionals","writeup":"DeGesh Medinfo brings health professionals close to your doorstep"},
];

int activePage = 0;




  @override
  Widget build(BuildContext context) {
  return Scaffold(
    appBar:AppBar(
      backgroundColor:Constants().primaryBackground
    ),
    body:SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.08,vertical: 30.0),
        child: ListView(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap:(){
                    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => Login()), (route) => false);
                  },
                  child: Container(
                    padding:const EdgeInsets.symmetric(horizontal: 10.0,vertical: 5.0),
                    decoration:BoxDecoration(
                      color:const Color(0xFFFFFFFF),
                      borderRadius:BorderRadius.circular(10.0),
                      border:Border.all(color:Colors.grey,width:1.0),
                      boxShadow: const [
                         BoxShadow(color:Colors.grey,blurRadius: 3,offset:Offset(0,3)),
                        BoxShadow(color:Colors.grey,blurRadius: 3,offset:Offset(3,0)),
                      ]
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.login,color:Color(0xFF056e17),size:20.0),
                        const SizedBox(width:10.0),
                        Text("Skip",style:GoogleFonts.nunitoSans(color:const Color(0xFF056e17),fontWeight: FontWeight.w600,fontSize:12.0))
                        ],
                    ),
                  ),
                )
              ],
            ),

            SizedBox(height: MediaQuery.of(context).size.height * 0.05),

            Container(
              height: MediaQuery.of(context).size.height * 0.5,
              child: PageView.builder(
                onPageChanged: (value){
                  setState(() {
                    activePage = value;
                  });
                },
                itemCount: images.length,
                itemBuilder: (context,index){
                return Column(
                  children: [
                    Center(
                      child: Container(
                        height:MediaQuery.of(context).size.height * 0.3,
                        width:MediaQuery.of(context).size.width * 0.6,
                        decoration:BoxDecoration(
                          image:DecorationImage(image:AssetImage(images[index]["image"]),fit:BoxFit.cover),
                          shape:BoxShape.circle
                        )
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(images[index]["caption"],style:GoogleFonts.nunitoSans(fontSize:16.0,fontWeight: FontWeight.w800))
                      ],
                    ),
                    Text(images[index]["writeup"],style: GoogleFonts.nunitoSans(fontWeight: FontWeight.w600,fontSize:12.0),textAlign: TextAlign.center,)
                  ],
                );
              }),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: Container(
                    padding:EdgeInsets.symmetric(horizontal: 30.0,vertical: 10.0),
                    decoration:BoxDecoration(
                      color:Color(0xFFF0F0F0),
                      borderRadius: BorderRadius.circular(10)
                    ),
                    child: Row(
                      children: List.generate(images.length, (index) => Container(
                        margin: EdgeInsets.only(right: 5.0),
                         padding:const EdgeInsets.all(5.0),
                        decoration: BoxDecoration(
                          shape:BoxShape.circle,
                          color:index == activePage ? Colors.orange : Colors.transparent,
                          border:index == activePage ? Border.all(color:Colors.orange) : Border.all(color:Colors.grey,width:1.0)
                        ),
                      )),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40.0,),

            BigButton(context, text: "Get Started", isLoading: false, pressed: (){
            Navigator.push(context,MaterialPageRoute(builder: (context) => const Signup()));
            }),
            const SizedBox(height:20.0),
  


          ],
        ),
      ),
    )
  );
}

}