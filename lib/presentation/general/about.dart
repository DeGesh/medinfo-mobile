
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:flutter/material.dart';

class About extends StatefulWidget {
  const About({super.key});

  @override
  State<About> createState() => _AboutState();
}

class _AboutState extends State<About> {
 


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const MediumText(text: "DeGesh MedInfo"),
        centerTitle: true,
      ),
      body:ListView(
        children: [
          Container(
            decoration: ThemeHelper().containerDecoration(),
            padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
            margin: const EdgeInsets.only(top:10.0,bottom: 10.0),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MediumText(text: "Our Company"),
                Row(
                  children: [
                    Expanded(child: SmallText(text: "DeGesh Medinfo is developed and managed by DeGesh Group Limited, a registered company in the United"+
"Kingdom. The company employs digital technologies and practical experience of its team to provide a secure platform for individuals and healthcare organizations. Degesh Medinfo team is a group of business developers, startup coaches, entrepreneurship educators and new"+
" technology commercialization experts. The team has PhD and MSc holders with more than 10 years of working experience. The team members are serial entrepreneurs, and they belong to different professional bodies as Fellow and Associate members"
))
                  ],
                )
              ],
            ),
          ),


Container(
  decoration: ThemeHelper().containerDecoration(),
  padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
  margin: const EdgeInsets.only(bottom:10.0),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const MediumText(text: "Our Vision, Mission & Values"),

      const MediumText(text: "Vision"),
      const Row(
        children: [
          Expanded(
            child: SmallText(text: "To be a leading company offering a secured digital platform for medical field globally"),
          )
        ],
      ),
      ThemeHelper().gap(context,0.02),
      const MediumText(text: "Mission"),
     const Row(
        children: [
          Expanded(child: SmallText(text: "To develop and manage a digital platform for recording, tracking and providing medical information through an app and websites."))
        ],
      ),
      const SizedBox(height: 10.0),
     const  Row(
        children: [
          Expanded(child: SmallText(text: "To make medical record management available to every part ofthe world"))
        ],
      ),

       ThemeHelper().gap(context,0.02),
      const  MediumText(text: "Values"),
      const SmallText(text: "Focusing on users"),
      const SizedBox(height: 10.0),
       const SmallText(text: "Taking actions."),
      const SizedBox(height: 10.0),
       const SmallText(text: "Delivering as promised.")


    ],
  ),
),


Container(
  decoration: ThemeHelper().containerDecoration(),
  padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const MediumText(text: "Our Services"),
      const MediumText(text:"Medical information management"),
      const Row(
        children: [Expanded(
          child: SmallText(text: "Our company helps in collecting, organizing and managing medical information. We also help in keeping your records as well as analyzing your medical and business data for your efficient business decision makings."),
        )],
      ),
      ThemeHelper().gap(context, 0.02),


       const MediumText(text:"Advertisement"),
      const Row(
        children: [Expanded(
          child: SmallText(text: "We provide advertisement avenues for all users of our e-Medinfo platform as well as other social media platforms such as Facebook, Instagram and TikTok."),
        )],
      ),
      ThemeHelper().gap(context, 0.02),

       const MediumText(text:"Medical Research & Development"),
      const Row(
        children: [Expanded(
          child: SmallText(text: " Our company can help you in conducting various medical research via our platforms. We can also help you to link with research partners and collaborators."),
        )],
      ),
      ThemeHelper().gap(context, 0.02),



         const MediumText(text:"Commercialization of medical technologies"),
      const Row(
        children: [Expanded(
          child: SmallText(text: "We are experts in technology commercialization. So, we are ready and happy to support your new businesses around your new medical technologies."),
        )],
      ),
      ThemeHelper().gap(context, 0.02),




         const MediumText(text:"Recruitment of healthcare staff"),
      const Row(
        children: [Expanded(
          child: SmallText(text: "Our company can recruit and shortlist healthcare professionals.We can also provide advisory support for you by recommending high performing healthcare professionals."),
        )],
      ),
      ThemeHelper().gap(context, 0.02),



        const MediumText(text:"Training and Educations"),
      const Row(
        children: [Expanded(
          child: SmallText(text: "We provide training, seminars, workshops and healthcare online certifications through our partners for healthcare professionals."),
        )],
      ),
      





       
    ],
  ),
),


ThemeHelper().gap(context, 0.06)

        ],
      )
    );
  }
}